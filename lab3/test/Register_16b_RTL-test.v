//========================================================================
// Register_16b_RTL-test
//========================================================================

`include "ece2300/ece2300-test.v"
`include "lab3/Register_16b_RTL.v"

module Top();

  //----------------------------------------------------------------------
  // Setup
  //----------------------------------------------------------------------

  logic clk;
  logic rst_implicit;

  TestUtilsClkRst t
  (
    .clk (clk),
    .rst (rst_implicit)
  );

  //----------------------------------------------------------------------
  // Instantiate design under test
  //----------------------------------------------------------------------

  logic        rst;
  logic        en;
  logic [15:0] d;
  logic [15:0] q;

  Register_16b_RTL register
  (
    .clk (clk),
    .rst (rst),
    .en  (en),
    .d   (d),
    .q   (q)
  );

  // We have two ways to reset the design under test: (1) the ECE 2300
  // testing framework will automatically reset the design under test
  // before each test case using the rst_implicit signal; and (2) our
  // test cases can also explicitly reset the design under test to enable
  // directed test cases for reset using the rst_explicit signal. So the
  // actual reset used for the design under test is just the OR of these
  // two signals.

  logic rst_explicit;
  assign rst = rst_implicit | rst_explicit;

  //----------------------------------------------------------------------
  // Include test cases
  //----------------------------------------------------------------------

  `include "lab3/test/Register_16b-test-cases.v"

endmodule

