module tb_load_extend;
reg [2:0] f;reg [1:0] off;wire [31:0] v;load_extend dut(32'h80ff1234,off,f,v);
initial begin off=2;f=0;#1;if(v!==32'hffffffff)$fatal;f=4;#1;if(v!==255)$fatal;off=2;f=1;#1;if(v!==32'hffff80ff)$fatal;$display("PASS load");$finish;end
endmodule
