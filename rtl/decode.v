module decode(input [31:0] insn,output reg legal,wr,ld,st,branch,jump,use1,use2,output reg halt);
wire [6:0] op=insn[6:0];wire [2:0] f=insn[14:12];wire [6:0] g=insn[31:25];
always @* begin
legal=1;wr=0;ld=0;st=0;branch=0;jump=0;use1=0;use2=0;halt=0;
case(op)
7'h33:begin wr=1;use1=1;use2=1;legal=g==0||(g==32&&(f==0||f==5));end
7'h13:begin wr=1;use1=1;legal=(f!=1||g==0)&&(f!=5||g==0||g==32);end
7'h03:begin wr=1;ld=1;use1=1;legal=f<=2||f==4||f==5;end
7'h23:begin st=1;use1=1;use2=1;legal=f<=2;end
7'h63:begin branch=1;use1=1;use2=1;legal=f<=1||f>=4;end
7'h6f:begin wr=1;jump=1;end
7'h67:begin wr=1;jump=1;use1=1;legal=f==0;end
7'h17,7'h37:wr=1;
7'h0f:legal=f==0;
7'h73:begin halt=insn==32'h73||insn==32'h100073;legal=halt;end
default:legal=0;
endcase
end
endmodule
