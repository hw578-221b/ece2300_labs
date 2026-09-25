//========================================================================
// Adder_16b-test-cases
//========================================================================
// This file is meant to be included in a test bench.

//------------------------------------------------------------------------
// check
//------------------------------------------------------------------------
// We set the inputs, wait 8 tau, check the outputs, wait 2 tau. Each
// check will take a total of 10 tau.

task check
  (
    input logic [15:0] in0_,
    input logic [15:0] in1_,
    input logic        cin_,
    input logic        cout_,
    input logic [15:0] sum_
  );
    if ( !t.failed ) begin
      t.num_checks += 1;

      #1;

      in0 = in0_;
      in1 = in1_;
      cin = cin_;

      #8;

      if ( t.n != 0 )
        $display( "%3d: %b + %b + %b (%5d + %5d + %b) > %b %b (%5d)", t.cycles,
                  in0, in1, cin, in0, in1, cin, cout, sum, sum );

      `ECE2300_CHECK_EQ( cout, cout_ );
      `ECE2300_CHECK_EQ( sum,  sum_  );

      #1;

    end
  endtask

  //------------------------------------------------------------------------
  // test_case_1_basic
  //------------------------------------------------------------------------

  task test_case_1_basic();
    t.test_case_begin("test_case_1_basic");

    //       in0    in1 cin cout sum
    check(     0,     0, 0, 0,     0 );
    check(     1,     1, 0, 0,     2 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_2_directed_cin0_cout0
  //----------------------------------------------------------------------

  task test_case_2_directed_cin0_cout0();

    t.test_case_begin ("test_case_2_directed_cin0_cout0");
    //     in0                      in1                      cin   cout  sum
    check( 16'b0000_0000_0000_0000, 16'b0000_0000_0000_0000, 1'b0, 1'b0, 16'b0000_0000_0000_0000 );
    check( 16'b0111_1111_1111_1111, 16'b0111_1111_1111_1111, 1'b0, 1'b0, 16'b1111_1111_1111_1110 );
    check( 16'b1111_1111_1111_1111, 16'b0000_0000_0000_0000, 1'b0, 1'b0, 16'b1111_1111_1111_1111 );
    check( 16'b0000_0000_0000_0000, 16'b1111_1111_1111_1111, 1'b0, 1'b0, 16'b1111_1111_1111_1111 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_3_directed_cin1_cout0
  //----------------------------------------------------------------------

  task test_case_3_directed_cin1_cout0();
    t.test_case_begin ("test_case_3_directed_cin1_cout0");

    //     in0                      in1                      cin   cout  sum
    check( 16'b0000_0000_0000_0000, 16'b0000_0000_0000_0000, 1'b1, 1'b0, 16'b0000_0000_0000_0001 );
    check( 16'b0111_1111_1111_1111, 16'b0111_1111_1111_1111, 1'b1, 1'b0, 16'b1111_1111_1111_1111 );
    check( 16'b1111_1111_1111_1110, 16'b0000_0000_0000_0000, 1'b1, 1'b0, 16'b1111_1111_1111_1111 );
    check( 16'b0000_0000_0000_0000, 16'b1111_1111_1111_1110, 1'b1, 1'b0, 16'b1111_1111_1111_1111 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_4_directed_cin0_cout1
  //----------------------------------------------------------------------

  task test_case_4_directed_cin0_cout1();
    t.test_case_begin ("test_case_4_directed_cin0_cout1");

    //     in0                      in1                      cin   cout  sum
    check( 16'b1000_0000_0000_0000, 16'b1000_0000_0000_0000, 1'b0, 1'b1, 16'b0000_0000_0000_0000 );
    check( 16'b1111_1111_1111_1111, 16'b1111_1111_1111_1111, 1'b0, 1'b1, 16'b1111_1111_1111_1110 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_5_directed_cin1_cout1
  //----------------------------------------------------------------------

  task test_case_5_directed_cin1_cout1();
    t.test_case_begin ("test_case_5_directed_cin1_cout1");

    //     in0                      in1                      cin   cout  sum
    check( 16'b1000_0000_0000_0000, 16'b1000_0000_0000_0000, 1'b1, 1'b1, 16'b0000_0000_0000_0001 );
    check( 16'b1111_1111_1111_1111, 16'b1111_1111_1111_1111, 1'b1, 1'b1, 16'b1111_1111_1111_1111 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_6_directed_every_carry_1
  //----------------------------------------------------------------------

  task test_case_6_directed_every_carry_1();
    t.test_case_begin ("test_case_6_directed_every_carry_1");

    //     in0                      in1                      cin   cout  sum
    check( 16'b0111_1111_1111_1111, 16'b0111_1111_1111_1111, 1'b0, 1'b0, 16'b1111_1111_1111_1110 );
    check( 16'b1111_1111_1111_1111, 16'b1111_1111_1111_1111, 1'b0, 1'b1, 16'b1111_1111_1111_1110 );
    check( 16'b0111_1111_1111_1111, 16'b0111_1111_1111_1111, 1'b1, 1'b0, 16'b1111_1111_1111_1111 );
    check( 16'b1111_1111_1111_1111, 16'b1111_1111_1111_1111, 1'b1, 1'b1, 16'b1111_1111_1111_1111 ) ;

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_7_random
  //----------------------------------------------------------------------

  task test_case_7_random();
    logic [15:0] random_in0, random_in1, random_sum;
    logic [16:0] random_result;
    logic random_cin, random_cout;

    t.test_case_begin("test_case_7_random");

    for (int i=0; i<50; i=i+1) begin
      random_in0 = 16'($urandom(t.seed));
      random_in1 = 16'($urandom(t.seed));
      random_cin = 1'($urandom(t.seed));
      random_result = random_in0 + random_in1 + {16'b0, random_cin};
      random_cout = random_result[16];
      random_sum = random_result[15:0];

      check (random_in0, random_in1, random_cin, random_cout, random_sum);
    end

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_8_x_prop
  //----------------------------------------------------------------------

  task test_case_8_x_prop();
    t.test_case_begin ("test_case_8_x_prop");

    //     in0                      in1                      cin   cout  sum
    check( 16'bxxxx_xxxx_xxxx_xxxx, 16'bxxxx_xxxx_xxxx_xxxx, 1'bx, 1'bx, 16'bxxxx_xxxx_xxxx_xxxx );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // main
  //----------------------------------------------------------------------

  initial begin
    t.test_bench_begin();

    if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
    if ((t.n <= 0) || (t.n == 2)) test_case_2_directed_cin0_cout0();
    if ((t.n <= 0) || (t.n == 3)) test_case_3_directed_cin1_cout0();
    if ((t.n <= 0) || (t.n == 4)) test_case_4_directed_cin0_cout1();
    if ((t.n <= 0) || (t.n == 5)) test_case_5_directed_cin1_cout1();
    if ((t.n <= 0) || (t.n == 6)) test_case_6_directed_every_carry_1();
    if ((t.n <= 0) || (t.n == 7)) test_case_7_random();
    if ((t.n <= 0) || (t.n == 8)) test_case_8_x_prop();

    t.test_bench_end();
  end



