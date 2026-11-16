#-------------------------------------------------------------------------
# test2
#-------------------------------------------------------------------------
# Read MMIO in0 and write the result to MMIO out0 and out1

loop:
  lw   x1, 512(x0)  # load from MMIO in0
  sw   x1, 528(x0)  # store to MMIO out0
  sw   x1, 532(x0)  # store to MMIO out1
  jal  x0, loop

