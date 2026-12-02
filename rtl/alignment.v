module alignment(input ld,st,redirect,input [2:0] f,input [31:0] addr,target,output fault);
assign fault=(redirect&&target[1:0]!=0)||((ld||st)&&((f[1:0]==1&&addr[0])||(f[1:0]==2&&addr[1:0]!=0)));
endmodule
