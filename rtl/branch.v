module branch_compare(input [2:0] f,input [31:0] a,b,output reg taken);
always @* case(f)
0:taken=a==b;1:taken=a!=b;4:taken=$signed(a)<$signed(b);5:taken=$signed(a)>=$signed(b);6:taken=a<b;7:taken=a>=b;default:taken=0;
endcase
endmodule
