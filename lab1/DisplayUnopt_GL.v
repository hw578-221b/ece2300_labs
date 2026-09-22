//========================================================================
// DisplayUnopt_GL
//========================================================================

`ifndef DISPLAY_UNOPT_GL_V
`define DISPLAY_UNOPT_GL_V

`include "ece2300/ece2300-misc.v"
`include "lab1/BinaryToBinCodedDec_GL.v"
`include "lab1/BinaryToSevenSegUnopt_GL.v"

module DisplayUnopt_GL
(
  input  wire [4:0] in,
  output wire [6:0] seg_tens,
  output wire [6:0] seg_ones
);

  wire [3:0] tens, ones;

  BinaryToBinCodedDec_GL binary_to_bcd
  (
    .in   (in[4:0]),
    .tens (tens[3:0]),
    .ones (ones[3:0])
  );

  BinaryToSevenSegUnopt_GL binary_to_seven_tens
  (
    .in  (tens[3:0]),
    .seg (seg_tens[6:0])
  );

  BinaryToSevenSegUnopt_GL binary_to_seven_ones
  (
    .in  (ones[3:0]),
    .seg (seg_ones[6:0])
  );

endmodule

`endif  /* DISPLAY_UNOPT_GL_V */

