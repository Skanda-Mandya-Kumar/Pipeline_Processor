module top(input clk,reset,output [15:0] led);
wire halted,fault;wire [63:0] cycles,retired,stalls,flushes;
soc #(.INIT("benchmarks/forward.hex")) system(clk,reset,halted,fault,cycles,retired,stalls,flushes);
assign led={halted,fault,retired[13:0]};
endmodule
