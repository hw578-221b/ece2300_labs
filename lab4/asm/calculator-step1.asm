#-------------------------------------------------------------------------
# calculator-step1.asm
#-------------------------------------------------------------------------

loop:
  lw   x1, 512(x0)  # load from MMIO in0
  lw   x2, 516(x0)  # load from MMIO in1

  sw   x1, 528(x0)  # store to MMIO out0
  sw   x2, 532(x0)  # store to MMIO out1

  add  x4, x1, x2

  sw   x4, 536(x0)

  jal  x0, loop