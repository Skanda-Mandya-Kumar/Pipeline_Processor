module tb_pipeline;
reg clk=0,reset=1;always #5 clk=~clk;
wire halted,fault;wire [63:0] cycles,retired,stalls,flushes;
soc dut(clk,reset,halted,fault,cycles,retired,stalls,flushes);
reg [1023:0] program;integer expected_fault,rd;reg [31:0] expected;integer min_stalls,min_flushes,check_mem;
initial begin
if(!$value$plusargs("program=%s",program))$fatal(1,"missing program");
if(!$value$plusargs("rd=%d",rd))rd=0;
if(!$value$plusargs("expected=%h",expected))expected=0;
if(!$value$plusargs("fault=%d",expected_fault))expected_fault=0;
if(!$value$plusargs("stalls=%d",min_stalls))min_stalls=0;
if(!$value$plusargs("flushes=%d",min_flushes))min_flushes=0;
if(!$value$plusargs("check_mem=%d",check_mem))check_mem=0;
#1;$readmemh(program,dut.rom.mem);
repeat(3)@(negedge clk);reset=0;
repeat(500)begin @(negedge clk);if(halted)begin
if(fault!==expected_fault[0])$fatal(1,"fault mismatch");
if(dut.cpu.rf.r[rd]!==expected)$fatal(1,"register mismatch");
if(dut.cpu.rf.r[0]!==0)$fatal(1,"x0 changed");
if(stalls<min_stalls||flushes<min_flushes)$fatal(1,"counter mismatch");
if(check_mem&&dut.ram.mem[0]!==0)$fatal(1,"wrong-path store");
$display("PASS cycles=%0d retired=%0d stalls=%0d flushes=%0d",cycles,retired,stalls,flushes);$finish;
end end
$fatal(1,"timeout");
end
endmodule
