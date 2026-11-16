#-------------------------------------------------------------------------
# test3
#-------------------------------------------------------------------------
# Read MMIO in1 and write the result to MMIO out1 and out2

loop:
  lw   x1, 516(x0)  # load from MMIO in1
  sw   x1, 532(x0)  # store to MMIO out1
  sw   x1, 536(x0)  # store to MMIO out2
  jal  x0, loop

