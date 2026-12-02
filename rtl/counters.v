module counters(input clk,reset,active,retire,stall,flush,output reg [63:0] cycles,retired,stalls,flushes);
always @(posedge clk) if(reset) begin cycles<=0;retired<=0;stalls<=0;flushes<=0;end else if(active) begin cycles<=cycles+1; if(retire)retired<=retired+1;if(stall)stalls<=stalls+1;if(flush)flushes<=flushes+1;end
endmodule
