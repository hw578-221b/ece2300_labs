#-------------------------------------------------------------------------
# door-monitor-step4.asm
#-------------------------------------------------------------------------

# traffic counter
addi x3, x0, 0
# value to compare
addi x2, x0, 1

start:

# wait for sensor to go high
loop:
lw x1, 0x20c(x0)
bne x1, x2, loop

# wait for sensor to go from high to low
loop2:
lw x1, 0x20c(x0)
bne x1, x0, loop2

# increment counter
addi x3, x3, 1

# display result via out0
sw x3, 0x210(x0)

# play the alarm note
addi x4, x0, 1
sw x4, 0x21c(x0)

# delay for ~400ms
delay:
lw x5, 0x100(x0)
addi x5, x5, -1
bne x5, x0, delay

# turn off alarm
sw x0, 0x21c(x0)

jal x0, start

.data
  .word 1000000