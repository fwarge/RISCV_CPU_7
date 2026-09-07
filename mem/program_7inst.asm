# 七条指令基础程序，数据存储器0和4地址需预置15和4。
    lw   x1, 0(x0)
    lw   x2, 4(x0)
    add  x3, x1, x2
    sub  x4, x1, x2
    and  x5, x1, x2
    or   x6, x1, x2
    sw   x3, 8(x0)
    beq  x3, x3, finish
    add  x7, x1, x2
finish:
    beq  x0, x0, finish
