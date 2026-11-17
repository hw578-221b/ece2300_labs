#-------------------------------------------------------------------------
# calculator-step2.asm
#-------------------------------------------------------------------------

loop:
  lw   x1, 512(x0)  # load from MMIO in0
  lw   x2, 516(x0)  # load from MMIO in1
  lw   x3, 520(x0)  # load from MMIO in2

  sw   x1, 528(x0)  # store to MMIO out0
  sw   x2, 532(x0)  # store to MMIO out1

  bne  x3, x0, x3_not_0

  add  x4, x1, x2
  
  sw   x4, 536(x0)

  jal  x0, loop

x3_not_0:
  mul  x4, x1, x2
  sw   x4, 536(x0)
  jal  x0, loop