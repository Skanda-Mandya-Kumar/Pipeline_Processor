module soc #(parameter INIT="")(input clk,reset,output halted,fault,output [63:0] cycles,retired,stalls,flushes);
wire [31:0] ia,id,da,dw,dr;wire [3:0] we;
imem #(.INIT(INIT)) rom(ia,id);
dmem ram(clk,da,dw,we,dr);
pipeline cpu(clk,reset,ia,id,da,dw,we,dr,halted,fault,cycles,retired,stalls,flushes);
endmodule
