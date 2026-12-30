.section .text
.globl _start
_start:
    addi x1, x0, 256
    addi x2, x0, 23
    sw   x2, 0(x1)
    addi x2, x0, -5
    sw   x2, 4(x1)
    sw   x0, 8(x1)
    addi x2, x0, 42
    sw   x2, 12(x1)
    addi x2, x0, -17
    sw   x2, 16(x1)
    addi x2, x0, 8
    sw   x2, 20(x1)
    sw   x2, 24(x1)
    addi x2, x0, -1
    sw   x2, 28(x1)
    addi x2, x0, 99
    sw   x2, 32(x1)
    addi x2, x0, 3
    sw   x2, 36(x1)
    addi x3, x0, 9
    addi x10, x0, 0
    addi x11, x0, 0
outer:
    addi x4, x1, 0
    addi x5, x3, 0
inner:
    lw   x6, 0(x4)
    lw   x7, 4(x4)
    bge  x7, x6, ordered
    sw   x7, 0(x4)
    sw   x6, 4(x4)
    addi x11, x11, 1
ordered:
    addi x10, x10, 1
    addi x4, x4, 4
    addi x5, x5, -1
    bne  x5, x0, inner
    addi x3, x3, -1
    bne  x3, x0, outer
halt:
    jal  x0, halt
