module tb_forward;
reg [4:0] rs,er,wr;reg ew,ww;wire [31:0] v;
forward dut(rs,32'd1,ew,er,32'd2,ww,wr,32'd3,v);
initial begin rs=4;er=4;wr=4;ew=1;ww=1;#1;if(v!==2)$fatal;ew=0;#1;if(v!==3)$fatal;ww=0;#1;if(v!==1)$fatal;rs=0;#1;if(v!==0)$fatal;$display("PASS forward");$finish;end
endmodule
