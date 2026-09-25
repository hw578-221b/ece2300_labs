//========================================================================
// AdderRippleCarry_8b_GL-test
//========================================================================

`include "ece2300/ece2300-test.v"
`include "lab2/AdderRippleCarry_8b_GL.v"

module Top();

  //----------------------------------------------------------------------
  // Setup
  //----------------------------------------------------------------------

  TestUtils t();

  //----------------------------------------------------------------------
  // Instantiate design under test
  //----------------------------------------------------------------------

  logic [7:0] in0;
  logic [7:0] in1;
  logic       cin;
  logic       cout;
  logic [7:0] sum;

  AdderRippleCarry_8b_GL dut
  (
    .in0  (in0),
    .in1  (in1),
    .cin  (cin),
    .cout (cout),
    .sum  (sum)
  );

  //----------------------------------------------------------------------
  // check
  //----------------------------------------------------------------------
  // We set the inputs, wait 8 tau, check the outputs, wait 2 tau. Each
  // check will take a total of 10 tau.

  task check
  (
    input logic [7:0] in0_,
    input logic [7:0] in1_,
    input logic       cin_,
    input logic       cout_,
    input logic [7:0] sum_
  );
    if ( !t.failed ) begin
      t.num_checks += 1;

      #1;

      in0 = in0_;
      in1 = in1_;
      cin = cin_;

      #8;

      if ( t.n != 0 )
        $display( "%3d: %b + %b + %b (%3d + %3d + %b) > %b %b (%3d)", t.cycles,
                  in0, in1, cin, in0, in1, cin, cout, sum, sum );

      `ECE2300_CHECK_EQ( cout, cout_ );
      `ECE2300_CHECK_EQ( sum,  sum_  );

      #1;

    end
  endtask

  //----------------------------------------------------------------------
  // test_case_1_basic
  //----------------------------------------------------------------------

  task test_case_1_basic();
    t.test_case_begin ("test_case_1_basic");

    //     in0           in1           cin   cout  sum
    check( 8'b0000_0000, 8'b0000_0000, 1'b0, 1'b0, 8'b0000_0000 );
    check( 8'b0000_0001, 8'b0000_0001, 1'b0, 1'b0, 8'b0000_0010 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_2_directed_overflow
  //----------------------------------------------------------------------

  task test_case_2_directed_overflow();
    t.test_case_begin ("test_case_2_directed_overflow");

    //     in0           in1           cin   cout  sum
    check( 8'b1111_1111, 8'b0000_0000, 1'b1, 1'b1, 8'b0000_0000 );
    check( 8'b0000_0000, 8'b1111_1111, 1'b1, 1'b1, 8'b0000_0000 );
    check( 8'b1111_1111, 8'b0000_0001, 1'b0, 1'b1, 8'b0000_0000 );
    check( 8'b0000_0001, 8'b1111_1111, 1'b0, 1'b1, 8'b0000_0000 );
    check( 8'b1111_1111, 8'b1111_1111, 1'b0, 1'b1, 8'b1111_1110 );
    check( 8'b1111_1111, 8'b1111_1111, 1'b1, 1'b1, 8'b1111_1111 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_3_directed_cin0_cout0
  //----------------------------------------------------------------------

  task test_case_3_directed_cin0_cout0();
    t.test_case_begin ("test_case_3_directed_cin0_cout0");

    //     in0           in1           cin   cout  sum
    check( 8'b0000_0000, 8'b0000_0000, 1'b0, 1'b0, 8'b0000_0000 );
    check( 8'b0111_1111, 8'b0111_1111, 1'b0, 1'b0, 8'b1111_1110 );
    check( 8'b1111_1111, 8'b0000_0000, 1'b0, 1'b0, 8'b1111_1111 );
    check( 8'b0000_0000, 8'b1111_1111, 1'b0, 1'b0, 8'b1111_1111 );

    t.test_case_end();
  endtask
  
  //----------------------------------------------------------------------
  // test_case_4_directed_cin1_cout0
  //----------------------------------------------------------------------

  task test_case_4_directed_cin1_cout0();
    t.test_case_begin ("test_case_4_directed_cin1_cout0");

    //     in0           in1           cin   cout  sum
    check( 8'b0000_0000, 8'b0000_0000, 1'b1, 1'b0, 8'b0000_0001 );
    check( 8'b0111_1111, 8'b0111_1111, 1'b1, 1'b0, 8'b1111_1111 );
    check( 8'b1111_1110, 8'b0000_0000, 1'b1, 1'b0, 8'b1111_1111 );
    check( 8'b0000_0000, 8'b1111_1110, 1'b1, 1'b0, 8'b1111_1111 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_5_directed_cin0_cout1
  //----------------------------------------------------------------------

  task test_case_5_directed_cin0_cout1();
    t.test_case_begin ("test_case_5_directed_cin0_cout1");

    //     in0           in1           cin   cout  sum
    check( 8'b1000_0000, 8'b1000_0000, 1'b0, 1'b1, 8'b0000_0000 );
    check( 8'b1111_1111, 8'b1111_1111, 1'b0, 1'b1, 8'b1111_1110 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_6_directed_cin1_cout1
  //----------------------------------------------------------------------

  task test_case_6_directed_cin1_cout1();
    t.test_case_begin ("test_case_6_directed_cin1_cout1");

    //     in0           in1           cin   cout  sum
    check( 8'b1000_0000, 8'b1000_0000, 1'b1, 1'b1, 8'b0000_0001 );
    check( 8'b1111_1111, 8'b1111_1111, 1'b1, 1'b1, 8'b1111_1111 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_7_directed_every_carry_1
  //----------------------------------------------------------------------

  task test_case_7_directed_every_carry_1();
    t.test_case_begin ("test_case_7_directed_every_carry_1");

    //     in0           in1           cin   cout  sum
    check( 8'b0111_1111, 8'b0111_1111, 1'b0, 1'b0, 8'b1111_1110 );
    check( 8'b1111_1111, 8'b1111_1111, 1'b0, 1'b1, 8'b1111_1110 );
    check( 8'b0111_1111, 8'b0111_1111, 1'b1, 1'b0, 8'b1111_1111 );
    check( 8'b1111_1111, 8'b1111_1111, 1'b1, 1'b1, 8'b1111_1111 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_8_random
  //----------------------------------------------------------------------

  task test_case_8_random();
    logic [7:0] random_in0, random_in1, random_sum;
    logic [8:0] random_result;
    logic random_cin, random_cout;

    t.test_case_begin ("test_case_8_random");

    for (int i=0; i<50; i=i+1) begin
      random_in0 = 8'($urandom(t.seed));
      random_in1 = 8'($urandom(t.seed));
      random_cin = 1'($urandom(t.seed));
      random_result = random_in0 + random_in1 + { 8'b0, random_cin };
      random_cout = random_result[8];
      random_sum = random_result[7:0];

      check( random_in0, random_in1, random_cin, random_cout, random_sum );
    end

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_9_x_prop
  //----------------------------------------------------------------------

  task test_case_9_x_prop();
    t.test_case_begin ("test_case_9_x_prop");

    //     in0           in1           cin   cout  sum
    check( 8'bxxxx_xxxx, 8'bxxxx_xxxx, 1'bx, 1'bx, 8'bxxxx_xxxx );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // main
  //----------------------------------------------------------------------

  initial begin
    t.test_bench_begin();

    if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
    if ((t.n <= 0) || (t.n == 2)) test_case_2_directed_overflow();
    if ((t.n <= 0) || (t.n == 3)) test_case_3_directed_cin0_cout0();
    if ((t.n <= 0) || (t.n == 4)) test_case_4_directed_cin1_cout0();
    if ((t.n <= 0) || (t.n == 5)) test_case_5_directed_cin0_cout1();
    if ((t.n <= 0) || (t.n == 6)) test_case_6_directed_cin1_cout1();
    if ((t.n <= 0) || (t.n == 7)) test_case_7_directed_every_carry_1();
    if ((t.n <= 0) || (t.n == 8)) test_case_8_random();
    if ((t.n <= 0) || (t.n == 9)) test_case_9_x_prop();

    t.test_bench_end();
  end

endmodule

