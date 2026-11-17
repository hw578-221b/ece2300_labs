#-------------------------------------------------------------------------
# test5
#-------------------------------------------------------------------------
# Read MMIOs in0, in1, in2 and write MMIOs out0, out1, out2, out3

loop:

  lw   x1, 512(x0)  # load from MMIO in0
  lw   x2, 516(x0)  # load from MMIO in1
  lw   x3, 520(x0)  # load from MMIO in2
  lw   x4, 524(x0)  # load from MMIO in3

  sw   x1, 528(x0)  # store to MMIO out0
  sw   x2, 532(x0)  # store to MMIO out1
  sw   x3, 536(x0)  # store to MMIO out2
  sw   x4, 540(x0)  # store to MMIO out3

  jal  x0, loop

