#-------------------------------------------------------------------------
# door-monitor-step1.asm
#-------------------------------------------------------------------------

start:

# pull from distance sensor
lw x1, 0x20c(x0)

# display result via out0
sw x1, 0x210(x0)

jal x0, start