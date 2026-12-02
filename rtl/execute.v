module execute(input [31:0] insn,pc,a,b,imm,output reg [31:0] result,target,output redirect);
wire [6:0] op=insn[6:0];wire [2:0] f=insn[14:12];
wire [31:0] y;wire taken;
alu u(f,insn[30]&&(op==7'h33||(op==7'h13&&f==5)),a,op==7'h13?imm:b,y);
branch_compare c(f,a,b,taken);
assign redirect=op==7'h6f||op==7'h67||(op==7'h63&&taken);
always @* begin
result=y;target=pc+imm;
case(op)
7'h03,7'h23:result=a+imm;
7'h37:result=imm;
7'h17:result=pc+imm;
7'h6f:result=pc+4;
7'h67:begin result=pc+4;target=(a+imm)&32'hfffffffe;end
default:begin end
endcase
end
endmodule
