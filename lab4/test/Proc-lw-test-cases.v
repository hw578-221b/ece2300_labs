//========================================================================
// Proc-lw-test-cases
//========================================================================

//------------------------------------------------------------------------
// test_case_1_basic
//------------------------------------------------------------------------

task test_case_1_basic();
  t.test_case_begin( "test_case_1_basic" );

  // Write assembly program into memory

  asm( 'h000, "addi x1, x0, 0x100" );
  asm( 'h004, "lw   x2, 0(x1)"     );

  // Write data into memory

  data( 'h100, 'hdead_beef );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'h000, 1, 5'd1, 32'h0000_0100 ); // addi x1, x0, 0x100
  check_trace( 'h004, 1, 5'd2, 32'hdead_beef ); // lw   x2, 0(x1)

  t.test_case_end();
endtask

task test_case_2_pos_offset();
  t.test_case_begin( "test_case_2_pos_offset" );

  // Write assembly program into memory

  asm( 'h000, "addi x1, x0, 0x100" );
  asm( 'h004, "lw   x1, 0(x1)"     );
  asm( 'h008, "lw   x2, 0(x1)"     );
  asm( 'h00c, "lw   x3, 4(x1)"     );
  asm( 'h010, "lw   x4, 8(x1)"    );
  asm( 'h014, "lw   x5, 12(x1)"    );

  // Write data into memory

  data( 'h100, 'h0000_0104 );
  data( 'h104, 'h0102_0304 );
  data( 'h108, 'h0506_0708 );
  data( 'h10c, 'h1111_2222 );
  data( 'h110, 'h2222_3333 );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'h000, 1, 5'd1, 32'h0000_0100 );
  check_trace( 'h004, 1, 5'd1, 32'h0000_0104 );
  check_trace( 'h008, 1, 5'd2, 32'h0102_0304 );
  check_trace( 'h00c, 1, 5'd3, 32'h0506_0708 );
  check_trace( 'h010, 1, 5'd4, 32'h1111_2222 );
  check_trace( 'h014, 1, 5'd5, 32'h2222_3333 );

  t.test_case_end();
endtask

task test_case_3_neg_offset();
  t.test_case_begin( "test_case_3_neg_offset" );

  // Write assembly program into memory

  asm( 'h000, "addi x1, x0, 0x110"  );
  asm( 'h004, "lw   x1,  0(x1)"     );
  asm( 'h008, "lw   x2,  0(x1)"     );
  asm( 'h00c, "lw   x3, -4(x1)"     );
  asm( 'h010, "lw   x4, -8(x1)"    );
  asm( 'h014, "lw   x5, -12(x1)"    );

  // Write data into memory

  data( 'h100, 'h3333_4444 );
  data( 'h104, 'h0102_0304 );
  data( 'h108, 'h0506_0708 );
  data( 'h10c, 'h1111_2222 );
  data( 'h110, 'h0000_010c );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'h000, 1, 5'd1, 32'h0000_0110 );
  check_trace( 'h004, 1, 5'd1, 32'h0000_010c );
  check_trace( 'h008, 1, 5'd2, 32'h1111_2222 );
  check_trace( 'h00c, 1, 5'd3, 32'h0506_0708 );
  check_trace( 'h010, 1, 5'd4, 32'h0102_0304 );
  check_trace( 'h014, 1, 5'd5, 32'h3333_4444 );

  t.test_case_end();
endtask

task test_case_4_pos_unaligned();
  t.test_case_begin( "test_case_4_pos_unaligned" );

  // Write assembly program into memory

  asm( 'h000, "addi x1, x0, 0x100" );
  asm( 'h004, "lw   x1, 0(x1)"     );
  asm( 'h008, "lw   x2, 1(x1)"     );
  asm( 'h00c, "lw   x3, 5(x1)"     );
  asm( 'h010, "lw   x4, 9(x1)"    );
  asm( 'h014, "lw   x5, 13(x1)"    );

  // Write data into memory

  data( 'h100, 'h0000_0103 );
  data( 'h104, 'h0102_0304 );
  data( 'h108, 'h0506_0708 );
  data( 'h10c, 'h1111_2222 );
  data( 'h110, 'h2222_3333 );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'h000, 1, 5'd1, 32'h0000_0100 );
  check_trace( 'h004, 1, 5'd1, 32'h0000_0103 );
  check_trace( 'h008, 1, 5'd2, 32'h0102_0304 );
  check_trace( 'h00c, 1, 5'd3, 32'h0506_0708 );
  check_trace( 'h010, 1, 5'd4, 32'h1111_2222 );
  check_trace( 'h014, 1, 5'd5, 32'h2222_3333 );

  t.test_case_end();
endtask

task test_case_5_neg_unaligned();
  t.test_case_begin( "test_case_5_neg_unaligned" );

  // Write assembly program into memory

  asm( 'h000, "addi x1, x0, 0x110"  );
  asm( 'h004, "lw   x1,  0(x1)"     );
  asm( 'h008, "lw   x2, -1(x1)"     );
  asm( 'h00c, "lw   x3, -5(x1)"     );
  asm( 'h010, "lw   x4, -9(x1)"     );
  asm( 'h014, "lw   x5, -13(x1)"    );

  // Write data into memory

  data( 'h100, 'h3333_4444 );
  data( 'h104, 'h0102_0304 );
  data( 'h108, 'h0506_0708 );
  data( 'h10c, 'h1111_2222 );
  data( 'h110, 'h0000_010d );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'h000, 1, 5'd1, 32'h0000_0110 );
  check_trace( 'h004, 1, 5'd1, 32'h0000_010d );
  check_trace( 'h008, 1, 5'd2, 32'h1111_2222 );
  check_trace( 'h00c, 1, 5'd3, 32'h0506_0708 );
  check_trace( 'h010, 1, 5'd4, 32'h0102_0304 );
  check_trace( 'h014, 1, 5'd5, 32'h3333_4444 );

  t.test_case_end();
endtask

task test_case_6_pointer_chasing();
  t.test_case_begin( "test_case_6_pointer_chasing" );

  // Write assembly program into memory

  asm( 'h000, "addi x1, x0, 0x100" );
  asm( 'h004, "lw   x2, 0(x1)"     );
  asm( 'h008, "lw   x3, 0(x2)"     );
  asm( 'h00c, "lw   x4, 0(x3)"     );
  asm( 'h010, "lw   x5, 0(x4)"     );
  asm( 'h014, "lw   x6, 0(x5)"     );

  // Write data into memory

  data( 'h100, 'h0000_0104 );
  data( 'h104, 'h0000_0108 );
  data( 'h108, 'h0000_010c );
  data( 'h10c, 'h0000_0110 );
  data( 'h110, 'hdead_beef );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'h000, 1, 5'd1, 32'h0000_0100 );
  check_trace( 'h004, 1, 5'd2, 32'h0000_0104 );
  check_trace( 'h008, 1, 5'd3, 32'h0000_0108 );
  check_trace( 'h00c, 1, 5'd4, 32'h0000_010c );
  check_trace( 'h010, 1, 5'd5, 32'h0000_0110 );
  check_trace( 'h014, 1, 5'd6, 32'hdead_beef );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// main
//------------------------------------------------------------------------

initial begin
  t.test_bench_begin();

  if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
  if ((t.n <= 0) || (t.n == 2)) test_case_2_pos_offset();
  if ((t.n <= 0) || (t.n == 3)) test_case_3_neg_offset();
  if ((t.n <= 0) || (t.n == 4)) test_case_4_pos_unaligned();
  if ((t.n <= 0) || (t.n == 5)) test_case_5_neg_unaligned();
  if ((t.n <= 0) || (t.n == 6)) test_case_6_pointer_chasing();

  t.test_bench_end();
end

