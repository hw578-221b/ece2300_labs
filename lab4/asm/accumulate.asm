#========================================================================
# accumulate.asm
#========================================================================

start:

  # wait for button to be pressed

  addi x1, x0, 1
wait_posedge:
  lw   x2, 0x208(x0)
  bne  x2, x1, wait_posedge

  # read and display size

  lw   x1, 0x200(x0)
  sw   x1, 0x210(x0)

  # set breadboard pin high for timing

  addi x3, x0, 1
  sw   x3, 0x21c(x0)

  #''' LAB ASSIGNMENT ''''''''''''''''''''''''''''''''''''''''''''''''''''
  # Write your accumulate loop, result goes in x4
  #>''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  addi x5, x0, 256
  addi x4, x0, 0
  add x7, x0, x1
loop:
  lw x6, 0(x5)
  add x4, x4, x6
  addi x5, x5, 4
  addi x7, x7, -1
  bne x7, x0, loop

  # set breadboard pin low for timing

  sw   x0, 0x21c(x0)

  # done

  sw   x4, 0x214(x0)
  jal  x0, start

#-------------------------------------------------------------------------
# data section
#-------------------------------------------------------------------------

.data

  .word 4 # cummulative sum = 4
  .word 1 # cummulative sum = 5
  .word 6 # cummulative sum = 11
  .word 2 # cummulative sum = 13
  .word 5 # cummulative sum = 18
  .word 0 # cummulative sum = 18
  .word 3 # cummulative sum = 21
  .word 7 # cummulative sum = 28
  .word 9 # ... should never read ...

