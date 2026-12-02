module pipeline(input clk,reset,output [31:0] imem_addr,input [31:0] imem_data,output [31:0] dmem_addr,dmem_wdata,output [3:0] dmem_we,input [31:0] dmem_rdata,output reg halted,fault,output [63:0] cycles,retired,stalls,flushes);
reg [31:0] pc,di,dp,ei,ep,ea,eb,em,mi,mres,mb,wval;
reg dv,ev,mv,wv,mwr,mld,mst,mstop,mfault,wwr,wstop,wfault,drain;
reg [4:0] wrd;
wire legal,wr,ld,st,br,jmp,u1,u2,stop;
wire [31:0] da,db,dim;
decode d(di,legal,wr,ld,st,br,jmp,u1,u2,stop);
immediate im(di,dim);
regfile rf(clk,reset,wv&&wwr&&!halted,wrd,di[19:15],di[24:20],wval,da,db);
wire el,ew,eld,est,ebr,ej,eu1,eu2,eh;
decode ed(ei,el,ew,eld,est,ebr,ej,eu1,eu2,eh);
wire [31:0] fa,fb,res,target,loaded,storedata;
wire red,mis,stall;
forward f1(ei[19:15],ea,mv&&mwr&&!mld,mi[11:7],mres,wv&&wwr,wrd,wval,fa);
forward f2(ei[24:20],eb,mv&&mwr&&!mld,mi[11:7],mres,wv&&wwr,wrd,wval,fb);
hazard h(dv,ev&&eld,ei[11:7],di[19:15],di[24:20],u1,u2,stall);
execute ex(ei,ep,fa,fb,em,res,target,red);
alignment al(eld,est,red,ei[14:12],res,target,mis);
wire bad=ev&&(!el||mis);wire endex=ev&&(eh||bad);wire flush=ev&&red&&!bad;
wire [3:0] mask;
store_mask sm(mb,mres[1:0],mi[14:12],mask,storedata);
load_extend le(dmem_rdata,mres[1:0],mi[14:12],loaded);
assign imem_addr=pc;assign dmem_addr=mres;assign dmem_wdata=storedata;
assign dmem_we=mv&&mst&&!halted?mask:0;
counters ct(clk,reset,!halted,wv&&!wstop&&!wfault,stall&&!drain&&!flush&&!endex,flush,cycles,retired,stalls,flushes);
always @(posedge clk) begin
if(reset) begin pc<=0;dv<=0;ev<=0;mv<=0;wv<=0;halted<=0;fault<=0;drain<=0; mwr<=0;mld<=0;mst<=0;mstop<=0;mfault<=0;wwr<=0;wstop<=0;wfault<=0;end
else if(!halted) begin
if(wv&&(wstop||wfault)) begin halted<=1;fault<=wfault;end
wv<=mv;wrd<=mi[11:7];wval<=mld?loaded:mres;wwr<=mwr;wstop<=mstop;wfault<=mfault;
mv<=ev;mi<=ei;mres<=res;mb<=fb;mwr<=ew&&!bad&&!eh;mld<=eld&&!bad;mst<=est&&!bad;mstop<=eh;mfault<=bad;
if(endex) begin drain<=1;dv<=0;ev<=0;end
else if(flush) begin pc<=target;dv<=0;ev<=0;end
else if(drain) begin dv<=0;ev<=0;end
else if(stall) ev<=0;
else begin ev<=dv;ei<=di;ep<=dp;ea<=da;eb<=db;em<=dim;dv<=1;di<=imem_data;dp<=pc;pc<=pc+4;end
end
end
endmodule
