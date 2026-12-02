.text
addi x1,x0,64
addi x2,x0,-1
sb x2,0(x1)
lb x3,0(x1)
lbu x4,0(x1)
ebreak
