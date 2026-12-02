module tb_immediate;
reg [31:0] i;wire [31:0] v;immediate dut(i,v);
initial begin i=32'hfff08093;#1;if(v!==32'hffffffff)$fatal;i=32'h123450b7;#1;if(v!==32'h12345000)$fatal;i=32'hfe009ee3;#1;if(v!==32'hfffffffc)$fatal;$display("PASS immediate");$finish;end
endmodule
