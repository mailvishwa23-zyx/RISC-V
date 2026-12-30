.section .text
.globl _start
_start:
    addi x1, x0, 32
    sw   x1, 16(x0)
    lw   x5, 16(x0)
    addi x6, x0, 5
    lw   x5, 16(x0)
    jalr x2, 0(x5)
    addi x3, x0, 99
    sw   x0, 16(x0)
target:
    add  x4, x5, x6
    lw   x7, 16(x0)
    add  x8, x7, x4
    lw   x9, 16(x0)
    sw   x9, 20(x0)
    lw   x10, 20(x0)
    beq  x10, x1, halt
    addi x3, x0, 11
    sw   x0, 16(x0)
halt:
    jal  x0, halt
