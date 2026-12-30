.section .text
.globl _start
_start:
    addi x1, x0, 17
    sw   x1, 256(x0)
    addi x1, x0, 320
    sw   x1, 260(x0)
    addi x1, x0, -4
    sw   x1, 320(x0)
    addi x1, x0, 272
    sw   x1, 324(x0)
    addi x1, x0, 23
    sw   x1, 272(x0)
    addi x1, x0, 384
    sw   x1, 276(x0)
    sw   x0, 384(x0)
    addi x1, x0, 288
    sw   x1, 388(x0)
    addi x1, x0, 9
    sw   x1, 288(x0)
    sw   x0, 292(x0)
    addi x5, x0, 256
    addi x7, x0, 512
    addi x10, x0, 0
    addi x11, x0, 0
visit:
    addi x12, x5, 0
    lw   x6, 0(x5)
    add  x10, x10, x6
    sw   x6, 0(x7)
    addi x7, x7, 4
    addi x11, x11, 1
    lw   x5, 4(x5)
    bne  x5, x0, visit
halt:
    jal  x0, halt
