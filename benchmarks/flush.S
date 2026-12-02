.text
beq x0,x0,target
sw x1,0(x0)
target: addi x2,x0,7
ebreak
