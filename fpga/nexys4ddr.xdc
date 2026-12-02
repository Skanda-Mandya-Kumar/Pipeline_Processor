set_property -dict { PACKAGE_PIN E3 IOSTANDARD LVCMOS33 } [get_ports clk]
create_clock -period 10.000 [get_ports clk]
set_property -dict { PACKAGE_PIN J15 IOSTANDARD LVCMOS33 } [get_ports reset]
set pins {H17 K15 J13 N14 R18 V17 U17 U16 V16 T15 U14 T16 V15 V14 V12 V11}
for {set i 0} {$i < 16} {incr i} {
  set_property PACKAGE_PIN [lindex $pins $i] [get_ports [format {led[%d]} $i]]
  set_property IOSTANDARD LVCMOS33 [get_ports [format {led[%d]} $i]]
}
