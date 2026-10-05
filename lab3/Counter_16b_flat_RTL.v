//========================================================================
// Counter_16b_flat_flat_RTL
//========================================================================
// When load is high, the counter should register the start and finish
// values at the end of the cycle. If start or finish change while load
// is low, then these changes should be ignored.
//
// When enable is high, the counter increments from the registered start
// value up to the registered finish value in incr steps, checking for
// equality on each cycle. Once the finish value is reached the counter
// holds at the finish value. When enable is low, the counter holds its
// current value and should not increment.
//
// The count output should always reflect the current count (i.e., it
// should not reflect the next count).
//
// The done signal should always reflect whether or not the current count
// and the registered finish values are equal. If they are equal then the
// done signal should be high. If they are not equal then the done signal
// should be low. If start == finish, the counter immediately asserts
// done after loading, since the initial count matches the finish value.
//
// The counter assumes the following about the inputs; behavior is
// undefined if any of these conditions is not satisfied.
//
//  - incr must not change while the counter is counting
//  - start, finish, and incr are 16-bit unsigned binary values
//  - start must be less than or equal to finish
//  - difference between finish and start must be divisible by incr
//

`ifndef COUNTER_16B_FLAT_RTL_V
`define COUNTER_16B_FLAT_RTL_V

`include "ece2300/ece2300-misc.v"
`include "lab3/Register_16b_RTL.v"

module Counter_16b_flat_RTL
(
  (* keep=1 *) input  logic        clk,
  (* keep=1 *) input  logic        rst,
  (* keep=1 *) input  logic        en,
  (* keep=1 *) input  logic        load,
  (* keep=1 *) input  logic [15:0] start,
  (* keep=1 *) input  logic [15:0] incr,
  (* keep=1 *) input  logic [15:0] finish,
  (* keep=1 *) output logic [15:0] count,
  (* keep=1 *) output logic        done
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement the counter using RTL modeling
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Your implementation must be divided into two sections shown below.

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( clk );
  `ECE2300_UNUSED( rst );
  `ECE2300_UNUSED( en );
  `ECE2300_UNUSED( load );
  `ECE2300_UNUSED( start );
  `ECE2300_UNUSED( incr );
  `ECE2300_UNUSED( finish );
  `ECE2300_FLOATING( count );
  `ECE2300_FLOATING( done );

  //''' SECTION 1 ''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Sequential Logic
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Do not use an always_ff block in this module. Instead, you must
  // instantiate one or more Register_16b_flat_RTL modules for all
  // sequential logic. You should not need to instantiate any other
  // modules.

  //''' SECTION 2 ''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Combinational Logic
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement the combinational logic using assign statements. You
  // should have one assign statement for each of the blocks in your
  // block diagram (i.e., one assign statement for each GL module you
  // used in your Counter_16b_GL). Do not use any always_comb blocks. Do
  // not instantiate any RTL modules to implement the combinational
  // logic. Do not use any explicit gate-level modeling.

endmodule

`endif /* COUNTER_16B_FLAT_RTL_V */
