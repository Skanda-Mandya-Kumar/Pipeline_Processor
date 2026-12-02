module load_extend(input [31:0] word,input [1:0] offset,input [2:0] f,output reg [31:0] value);
wire [31:0] shifted=word>>(8*offset);
always @* case(f)
0:value={{24{shifted[7]}},shifted[7:0]};
1:value={{16{shifted[15]}},shifted[15:0]};
2:value=word;
4:value={24'b0,shifted[7:0]};
5:value={16'b0,shifted[15:0]};
default:value=0;
endcase
endmodule
