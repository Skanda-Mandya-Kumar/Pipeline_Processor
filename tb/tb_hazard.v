module tb_hazard;
reg valid,load,u1,u2;reg [4:0] rd,r1,r2;wire stall;hazard dut(valid,load,rd,r1,r2,u1,u2,stall);
initial begin valid=1;load=1;rd=3;r1=3;r2=0;u1=1;u2=0;#1;if(stall!==1)$fatal;
u1=0;#1;if(stall!==0)$fatal;rd=0;r1=0;u1=1;#1;if(stall!==0)$fatal;$display("PASS hazard");$finish;end
endmodule
