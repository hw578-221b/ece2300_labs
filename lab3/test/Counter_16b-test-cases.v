//========================================================================
// Counter_16b Test Cases
//========================================================================
// This file is meant to be included in a testbench.

//------------------------------------------------------------------------
// check
//------------------------------------------------------------------------
// The ECE 2300 test framework adds a 1 tau delay with respect to the
// rising clock edge at the very beginning of the test bench. So if we
// immediately set the inputs this will take effect 1 tau after the clock
// edge. Then we wait 8 tau, check the outputs, and wait 2 tau which
// means the next check will again start 1 tau after the rising clock
// edge.

task check
(
  input logic        rst_,
  input logic        en_,
  input logic        load_,
  input logic [15:0] start_,
  input logic [15:0] incr_,
  input logic [15:0] finish_,
  input logic [15:0] count_,
  input logic        done_
);
  if ( !t.failed ) begin
    t.num_checks += 1;

    rst_explicit = rst_;
    en     = en_;
    load   = load_;
    start  = start_;
    incr   = incr_;
    finish = finish_;

    #8

    if ( t.n != 0 )
      $display( "%3d: %b %b (%4h, +%4h -> %4h) > %4h %b", t.cycles,
                en, load, start, incr, finish, count, done );

    `ECE2300_CHECK_EQ( count, count_ );
    `ECE2300_CHECK_EQ( done, done_ );

    #2;

  end
endtask

//------------------------------------------------------------------------
// test_case_1_basic_v1
//------------------------------------------------------------------------
// This basic test case should pass even for an incomplete counter where
// the counter is reset to zero and then simply counts up forever. This
// incomplete counter can ignore the start, finish, load, and en inputs
// and leave the done output undriven. The test case makes sure that
// after we reset the counter it counts up from 0 to 4. This test should
// also pass for a complete counter. Note that we ignore the done output.

task test_case_1_basic_v1();
  t.test_case_begin( "test_case_1_basic_v1" );

  //    rst en ld start   incr    finish  count   done
  check( 0, 1, 1, 16'd01, 16'd01, 16'd99, 16'd00, 1'b? );

  for( int i = 1; i < 5; i = i+1 )
    check( 0, 1, 0, 16'd01, 16'd01, 16'd99, 16'(i), 1'b? );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_2_basic_v2
//------------------------------------------------------------------------
// This basic test case should pass even for an incomplete counter which
// supports loading in a new start value but ignores the finish and en
// inputs and leaves the done output undriven. The test case makes sure
// that we can load in a new start value of 2 and then the counter will
// count from 2 to 4. This test should also pass for a complete counter.
// Note that we ignore the done output.

task test_case_2_basic_v2();
  t.test_case_begin( "test_case_2_basic_v2" );

  //    rst en ld start   incr    finish  count   done
  check( 0, 1, 1, 16'd02, 16'd01, 16'd99, 16'd00, 1'b? );

  for( int i = 2; i < 5; i = i+1 )
    check( 0, 1, 0, 16'd02, 16'd01, 16'd99, 16'(i), 1'b? );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_3_basic_v3
//------------------------------------------------------------------------
// This basic test case should pass even for an incomplete counter which
// supports loading in a new start and finish value but ignores the en
// input. The incomplete counter should set the done output correctly,
// but does not need to stop when done. The test case just makes sure
// that we can load in a new start value of 2 and then the counter will
// count from 2 to 4 and set the done signal high on the last cycle. This
// test should also pass for a complete counter.

task test_case_3_basic_v3();
  t.test_case_begin( "test_case_3_basic_v3" );

  //    rst en ld start   incr    finish  count   done
  check( 0, 1, 1, 16'd02, 16'd01, 16'd04, 16'd00, 1 );
  check( 0, 1, 0, 16'd02, 16'd01, 16'd04, 16'd02, 0 );
  check( 0, 1, 0, 16'd02, 16'd01, 16'd04, 16'd03, 0 );
  check( 0, 1, 0, 16'd02, 16'd01, 16'd04, 16'd04, 1 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_4_basic_v4
//------------------------------------------------------------------------
// This basic test case should pass even for an incomplete counter which
// supports loading in a new start and finish value but ignores the en
// input. The incomplete counter should set the done output correctly and
// also should stop when done. The test case makes sure that we can load
// in a new start value of 1 and then the counter will count from 1 to 4
// and set the done signal high on the last cycle; then the test case
// goes through the whole process a second time. This test should also
// pass for a complete counter.

task test_case_4_basic_v4();
  t.test_case_begin( "test_case_4_basic_v4" );

  //    rst en ld start   incr    finish  count   done
  check( 0, 1, 1, 16'd02, 16'd01, 16'd04, 16'd00, 1 );
  check( 0, 1, 0, 16'd02, 16'd01, 16'd04, 16'd02, 0 );
  check( 0, 1, 0, 16'd02, 16'd01, 16'd04, 16'd03, 0 );
  check( 0, 1, 0, 16'd02, 16'd01, 16'd04, 16'd04, 1 );

  //    rst en ld start   incr    finish  count   done
  check( 0, 1, 0, 16'd02, 16'd01, 16'd04, 16'd04, 1 );
  check( 0, 1, 0, 16'd02, 16'd01, 16'd04, 16'd04, 1 );

  //    rst en ld start   incr    finish  count   done
  check( 0, 1, 1, 16'd02, 16'd01, 16'd04, 16'd04, 1 );
  check( 0, 1, 0, 16'd02, 16'd01, 16'd04, 16'd02, 0 );
  check( 0, 1, 0, 16'd02, 16'd01, 16'd04, 16'd03, 0 );
  check( 0, 1, 0, 16'd02, 16'd01, 16'd04, 16'd04, 1 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_5_basic_v5
//------------------------------------------------------------------------
// This basic test case should pass for the complete counter which
// supports loading in a new start and finish value, sets the done output
// correctly, stops when done, and also holds when the en input is 0. The
// test case makes sure that we can load in a new start value of 1 and
// then the counter will count from 1 to 4 with en=0 for a few cycles and
// set the done signal high on the last cycle; then the test case goes
// through the whole process a second time.

task test_case_5_basic_v5();
  t.test_case_begin( "test_case_5_basic_v5" );

  //    rst en ld start   incr    finish  count   done
  check( 0, 1, 1, 16'd02, 16'd01, 16'd04, 16'd00, 1 );
  check( 0, 1, 0, 16'd02, 16'd01, 16'd04, 16'd02, 0 ); // count=2
  check( 0, 0, 0, 16'd02, 16'd01, 16'd04, 16'd03, 0 ); // en=0
  check( 0, 0, 0, 16'd02, 16'd01, 16'd04, 16'd03, 0 ); // en=0
  check( 0, 1, 0, 16'd02, 16'd01, 16'd04, 16'd03, 0 ); // count=3
  check( 0, 1, 0, 16'd02, 16'd01, 16'd04, 16'd04, 1 ); // count=4, done

  check( 0, 1, 0, 16'd02, 16'd01, 16'd04, 16'd04, 1 ); // count=4, done
  check( 0, 1, 0, 16'd02, 16'd01, 16'd04, 16'd04, 1 ); // count=4, done

  check( 0, 1, 1, 16'd02, 16'd01, 16'd04, 16'd04, 1 );
  check( 0, 1, 0, 16'd02, 16'd01, 16'd04, 16'd02, 0 ); // count=2
  check( 0, 0, 0, 16'd02, 16'd01, 16'd04, 16'd03, 0 ); // en=0
  check( 0, 0, 0, 16'd02, 16'd01, 16'd04, 16'd03, 0 ); // en=0
  check( 0, 1, 0, 16'd02, 16'd01, 16'd04, 16'd03, 0 ); // count=3
  check( 0, 1, 0, 16'd02, 16'd01, 16'd04, 16'd04, 1 ); // count=4, done

  t.test_case_end();
endtask

//----------------------------------------------------------------------
// test_case_6_directed_en_0
//----------------------------------------------------------------------

task test_case_6_directed_en_0();
  t.test_case_begin( "test_case_6_directed_en_0" );

  //    rst en ld start   incr    finish  count   done
  check( 0, 0, 1, 16'd02, 16'd01, 16'd04, 16'd00, 1 );
  check( 0, 0, 0, 16'd02, 16'd01, 16'd04, 16'd02, 0 );
  check( 0, 0, 0, 16'd02, 16'd01, 16'd04, 16'd02, 0 );
  check( 0, 0, 0, 16'd02, 16'd01, 16'd04, 16'd02, 0 );

  t.test_case_end();
endtask

//----------------------------------------------------------------------
// test_case_7_directed_ld_1
//----------------------------------------------------------------------

task test_case_7_directed_ld_1();
  t.test_case_begin( "test_case_7_directed_ld_1" );

  //    rst en ld start   incr    finish  count   done
  check( 0, 1, 1, 16'd02, 16'd01, 16'd99, 16'd00, 1 );
  check( 0, 1, 1, 16'd25, 16'd01, 16'd99, 16'd02, 0 );
  check( 0, 1, 1, 16'd82, 16'd01, 16'd99, 16'd25, 0 );
  check( 0, 1, 1, 16'd00, 16'd01, 16'd99, 16'd82, 0 );
  
  t.test_case_end();
endtask

//----------------------------------------------------------------------
// test_case_8_directed_start_equals_finish
//----------------------------------------------------------------------

task test_case_8_directed_start_equals_finish();
  t.test_case_begin( "test_case_8_directed_start_equals_finish" );

  //    rst en ld start   incr    finish  count   done
  check( 0, 1, 1, 16'd02, 16'd01, 16'd02, 16'd00, 1 );
  check( 0, 1, 0, 16'd02, 16'd01, 16'd02, 16'd02, 1 );
  check( 0, 1, 0, 16'd02, 16'd01, 16'd02, 16'd02, 1 );
  check( 0, 1, 0, 16'd02, 16'd01, 16'd02, 16'd02, 1 );
  
  t.test_case_end();
endtask

//----------------------------------------------------------------------
// test_case_9_directed_ld_0
//----------------------------------------------------------------------

task test_case_9_directed_ld_0();
  t.test_case_begin( "test_case_9_directed_ld_0" );

  //    rst en ld start     incr    finish  count   done
  check( 0, 1, 1, 16'd02,   16'd01, 16'd04, 16'd00, 1 );
  check( 0, 1, 0, 16'd63,   16'd01, 16'd04, 16'd02, 0 ); 
  check( 0, 1, 0, 16'd22,   16'd01, 16'd04, 16'd03, 0 ); 
  check( 0, 1, 0, 16'd8251, 16'd01, 16'd04, 16'd04, 1 ); 
  
  t.test_case_end();
endtask

//----------------------------------------------------------------------
// test_case_10_directed_pause
//----------------------------------------------------------------------

task test_case_10_directed_pause();
  t.test_case_begin( "test_case_10_directed_pause" );

  //    rst en ld start   incr    finish  count   done
  check( 0, 1, 1, 16'd02, 16'd01, 16'd04, 16'd00, 1 );
  check( 0, 1, 0, 16'd02, 16'd01, 16'd04, 16'd02, 0 ); 
  check( 0, 0, 0, 16'd02, 16'd01, 16'd04, 16'd03, 0 ); 
  check( 0, 0, 0, 16'd02, 16'd01, 16'd04, 16'd03, 0 ); 
  check( 0, 1, 0, 16'd02, 16'd01, 16'd04, 16'd03, 0 ); 
  check( 0, 1, 0, 16'd02, 16'd01, 16'd04, 16'd04, 1 ); 
  
  t.test_case_end();
endtask

//----------------------------------------------------------------------
// test_case_11_directed_reload
//----------------------------------------------------------------------

task test_case_11_directed_reload();
  t.test_case_begin( "test_case_11_directed_reload" );

  //    rst en ld start   incr    finish  count   done
  check( 0, 1, 1, 16'd02, 16'd02, 16'd10, 16'd00, 1 );
  check( 0, 1, 0, 16'd02, 16'd02, 16'd10, 16'd02, 0 );
  check( 0, 1, 0, 16'd02, 16'd02, 16'd10, 16'd04, 0 );
  check( 0, 1, 1, 16'd20, 16'd02, 16'd30, 16'd06, 0 );
  check( 0, 1, 0, 16'd20, 16'd02, 16'd30, 16'd20, 0 );
  check( 0, 1, 0, 16'd20, 16'd02, 16'd30, 16'd22, 0 );
  
  t.test_case_end();
endtask

//----------------------------------------------------------------------
// test_case_12_directed_reset
//----------------------------------------------------------------------

task test_case_12_directed_reset();
  t.test_case_begin( "test_case_12_directed_reset" );

  //    rst en ld start   incr    finish  count   done
  check( 0, 1, 1, 16'd02, 16'd02, 16'd10, 16'd00, 1 );
  check( 0, 1, 0, 16'd02, 16'd02, 16'd10, 16'd02, 0 );
  check( 0, 1, 0, 16'd02, 16'd02, 16'd10, 16'd04, 0 );
  check( 0, 1, 1, 16'd20, 16'd02, 16'd30, 16'd06, 0 );
  check( 0, 1, 0, 16'd20, 16'd02, 16'd30, 16'd20, 0 );
  check( 0, 1, 0, 16'd20, 16'd02, 16'd30, 16'd22, 0 );
  
  t.test_case_end();
endtask

//----------------------------------------------------------------------
// test_case_13_random
//----------------------------------------------------------------------

task test_case_13_random();
  logic [15:0] random_start, random_incr, random_finish, random_n, previous_finish;

  previous_finish = 16'b0;

  t.test_case_begin( "test_case_13_random" );

  for( int i = 0; i < 50; i = i + 1 ) begin
    random_start = 16'($urandom(t.seed) % 1000);
    random_incr = 16'(($urandom(t.seed) % 20) + 1);
    random_n = 16'($urandom(t.seed) % 20);
    random_finish = random_start + random_incr * random_n;

    //    rst en ld start         incr         finish         count             done
    check( 0, 1, 1, random_start, random_incr, random_finish, previous_finish,  1'd1 );

    for( int j = 0; j <= random_n; j = j + 1 ) begin
      
      logic [15:0] current_step;
      logic current_done;
      current_step = 16'(random_start + random_incr * j);
      current_done = current_step == random_finish;
      check( 0, 1, 0, random_start, random_incr, random_finish,
        current_step, current_done );

    end

    previous_finish = random_finish;

  end
  
  t.test_case_end();
endtask

//----------------------------------------------------------------------
// test_case_14_xprop
//----------------------------------------------------------------------

task test_case_14_xprop();
  t.test_case_begin( "test_case_14_xprop" );

  //     rst   en    ld    start       incr        finish      count       done
  check( 0,    1'dx, 1'dx, 16'dx,      16'dx,      16'dx,      16'd0,      1'd1 );
  check( 0,    1'dx, 1'dx, 16'dx,      16'dx,      16'dx,      16'dx,      1'dx );

  t.test_case_end();
endtask

initial begin
  t.test_bench_begin();

  if ((t.n <= 0) || (t.n == 1)) test_case_1_basic_v1();
  if ((t.n <= 0) || (t.n == 2)) test_case_2_basic_v2();
  if ((t.n <= 0) || (t.n == 3)) test_case_3_basic_v3();
  if ((t.n <= 0) || (t.n == 4)) test_case_4_basic_v4();
  if ((t.n <= 0) || (t.n == 5)) test_case_5_basic_v5();
  if ((t.n <= 0) || (t.n == 6)) test_case_6_directed_en_0();
  if ((t.n <= 0) || (t.n == 7)) test_case_7_directed_ld_1();
  if ((t.n <= 0) || (t.n == 8)) test_case_8_directed_start_equals_finish();
  if ((t.n <= 0) || (t.n == 9)) test_case_9_directed_ld_0();
  if ((t.n <= 0) || (t.n == 10)) test_case_10_directed_pause();
  if ((t.n <= 0) || (t.n == 11)) test_case_11_directed_reload();
  if ((t.n <= 0) || (t.n == 12)) test_case_12_directed_reset();
  if ((t.n <= 0) || (t.n == 13)) test_case_13_random();
  if ((t.n <= 0) || (t.n == 14)) test_case_14_xprop();

  t.test_bench_end();
end
