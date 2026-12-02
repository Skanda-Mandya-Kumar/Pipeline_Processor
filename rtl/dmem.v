module dmem #(parameter WORDS=1024)(input clk,input [31:0] addr,wdata,input [3:0] we,output [31:0] rdata);
reg [31:0] mem[0:WORDS-1];integer i,j;
initial for(i=0;i<WORDS;i=i+1)mem[i]=0;
assign rdata=addr[31:2]<WORDS?mem[addr[31:2]]:0;
always @(posedge clk) if(addr[31:2]<WORDS)for(j=0;j<4;j=j+1)if(we[j])mem[addr[31:2]][8*j+:8]<=wdata[8*j+:8];
endmodule
