#-------------------------------------------------------------------------
# test4
#-------------------------------------------------------------------------
# Read MMIO in3 and write the result to MMIO out3

loop:
  lw   x1, 520(x0)  # load from MMIO in3
  sw   x1, 540(x0)  # store to MMIO out3
  jal  x0, loop

