module store_mask(input [31:0] value,input [1:0] offset,input [2:0] f,output reg [3:0] mask,output [31:0] data);
assign data=value<<(8*offset);
always @* case(f)
0:mask=4'b0001<<offset;
1:mask=4'b0011<<offset;
2:mask=4'b1111;
default:mask=0;
endcase
endmodule
