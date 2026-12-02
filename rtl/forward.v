module forward(input [4:0] rs,input [31:0] original,input ex_we,input [4:0] ex_rd,input [31:0] ex_value,input wb_we,input [4:0] wb_rd,input [31:0] wb_value,output [31:0] value);
assign value=rs==0?0:ex_we&&ex_rd==rs?ex_value:wb_we&&wb_rd==rs?wb_value:original;
endmodule
