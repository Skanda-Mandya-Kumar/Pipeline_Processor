module imem #(parameter WORDS=1024,parameter INIT="")(input [31:0] addr,output [31:0] data);
reg [31:0] mem[0:WORDS-1];integer i;
initial begin for(i=0;i<WORDS;i=i+1)mem[i]=32'h00000013;if(INIT!="")$readmemh(INIT,mem);end
assign data=addr[31:2]<WORDS?mem[addr[31:2]]:32'h0;
endmodule
