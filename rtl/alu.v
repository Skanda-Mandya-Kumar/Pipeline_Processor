module alu(input [2:0] funct3,input alt,input [31:0] a,b,output reg [31:0] y);
always @* case(funct3)
0:y=alt?a-b:a+b;
1:y=a<<b[4:0];
2:y={31'b0,$signed(a)<$signed(b)};
3:y={31'b0,a<b};
4:y=a^b;
5:if(alt) y=$signed(a) >>> b[4:0]; else y=a>>b[4:0];
6:y=a|b;
7:y=a&b;
endcase
endmodule
