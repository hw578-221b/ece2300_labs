//========================================================================
// Counter_16b_struct_RTL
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

`ifndef COUNTER_16B_RTL_V
`define COUNTER_16B_RTL_V

`include "ece2300/ece2300-misc.v"
`include "lab2/Adder_16b_RTL.v"
`include "lab3/Mux2_16b_RTL.v"
`include "lab3/EqComparator_16b_RTL.v"
`include "lab3/Register_16b_RTL.v"

module Counter_16b_struct_RTL
(
  (* keep=1 *) input  wire        clk,
  (* keep=1 *) input  wire        rst,
  (* keep=1 *) input  wire        en,
  (* keep=1 *) input  wire        load,
  (* keep=1 *) input  wire [15:0] start,
  (* keep=1 *) input  wire [15:0] incr,
  (* keep=1 *) input  wire [15:0] finish,
  (* keep=1 *) output wire [15:0] count,
  (* keep=1 *) output wire        done
);

  wire [15:0] d_fin, q_fin;  // finish register wires
  wire done_eq;  // comparator wire
  wire [15:0] d_cnt, q_cnt;  // count register wires
  wire [15:0] sum;  // adder wire
  wire [15:0] en_to_done, done_to_start;  // more intermediary wires
  wire unused;  // for unused cout from adder

  // muxes

  Mux2_16b_RTL en_mux
  (
    .in0 (q_cnt),
    .in1 (sum),
    .sel (en),
    .out (en_to_done)
  );

  Mux2_16b_RTL done_mux
  (
    .in0 (en_to_done),
    .in1 (q_cnt),
    .sel (done_eq),
    .out (done_to_start)
  );

  Mux2_16b_RTL load_mux
  (
    .in0 (done_to_start),
    .in1 (start),
    .sel (load),
    .out (d_cnt)
  );

  Mux2_16b_RTL fin_mux
  (
    .in0 (q_fin),
    .in1 (finish),
    .sel (load),
    .out (d_fin)
  );

  // registers

  Register_16b_RTL cnt_reg
  (
    .clk (clk),
    .rst (rst),
    .en  (1'b1),
    .d   (d_cnt),
    .q   (q_cnt)
  );

  Register_16b_RTL fin_reg
  (
    .clk (clk),
    .rst (rst),
    .en  (1'b1),
    .d   (d_fin),
    .q   (q_fin)
  );

  // adder

  Adder_16b_RTL adder
  (
    .cin  (1'b0),
    .cout (unused),
    .in0  (q_cnt),
    .in1  (incr),
    .sum  (sum)
  );

  // comparator

  EqComparator_16b_RTL eq_comp
  (
    .in0 (q_fin),
    .in1 (q_cnt),
    .eq  (done_eq)
  );

  // output connections

  assign done  = done_eq;
  assign count = q_cnt;

endmodule

`endif  /* COUNTER_16B_RTL_V */
