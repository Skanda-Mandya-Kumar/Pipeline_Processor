cd [file normalize [file join [file dirname [info script]] ..]]
file mkdir build
read_verilog [glob rtl/*.v]
read_verilog fpga/top.v
read_xdc fpga/nexys4ddr.xdc
synth_design -top top -part xc7a100tcsg324-1
opt_design
place_design
route_design
report_utilization -file build/utilization.rpt
report_timing_summary -file build/timing.rpt
write_bitstream -force build/pipeline.bit
