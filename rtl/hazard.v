module hazard(input id_valid,ex_load,input [4:0] ex_rd,rs1,rs2,input use1,use2,output stall);
assign stall=id_valid&&ex_load&&ex_rd!=0&&((use1&&rs1==ex_rd)||(use2&&rs2==ex_rd));
endmodule
