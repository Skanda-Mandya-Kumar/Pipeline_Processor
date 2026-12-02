module regfile(input clk,reset,we,input [4:0] rd,rs1,rs2,input [31:0] wd,output [31:0] a,b);
reg [31:0] r[0:31]; integer i;
always @(posedge clk) if(reset) for(i=0;i<32;i=i+1) r[i]<=0; else if(we&&rd!=0) r[rd]<=wd;
assign a=rs1==0?0:(we&&rd==rs1?wd:r[rs1]);
assign b=rs2==0?0:(we&&rd==rs2?wd:r[rs2]);
endmodule
