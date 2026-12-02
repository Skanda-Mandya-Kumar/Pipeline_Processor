module tb_store_mask;
reg [1:0] off;reg [2:0] f;wire [3:0] m;wire [31:0] d;store_mask dut(32'h1234,off,f,m,d);
initial begin off=2;f=1;#1;if(m!==12||d!==32'h12340000)$fatal;off=1;f=0;#1;if(m!==2)$fatal;$display("PASS store");$finish;end
endmodule
