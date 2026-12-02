module tb_alu;
reg [2:0] f;reg alt;reg [31:0] a,b;wire [31:0] y;alu dut(f,alt,a,b,y);
initial begin f=0;alt=0;a=32'hffffffff;b=1;#1;if(y!==0)$fatal;
alt=1;a=5;b=2;#1;if(y!==3)$fatal;
f=5;a=32'h80000000;b=1;#1;if(y!==32'hc0000000)$fatal;
alt=0;#1;if(y!==32'h40000000)$fatal;
f=2;a=32'hffffffff;b=0;#1;if(y!==1)$fatal;$display("PASS ALU");$finish;end
endmodule
