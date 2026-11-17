#-------------------------------------------------------------------------
# calculator-step3.asm
#-------------------------------------------------------------------------

loop:
# load inputs
lw x1, 512(x0)
lw x2, 516(x0)
lw x3, 520(x0)

# display outputs
sw x1, 528(x0)
sw x2, 532(x0)

# addition
bne x3, x0, mul
add x4, x1, x2
jal x0, done

# multiplication
mul:
addi x5, x0, 1
bne x3, x5, sub
mul x4, x1, x2
jal x0, done

# subtraction
sub:
addi x5, x0, -1
mul x4, x2, x5
add x4, x1, x4
jal x0, done

# done
done:
sw x4, 536(x0)
jal x0, loop

