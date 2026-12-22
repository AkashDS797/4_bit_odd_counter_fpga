## Clock Signal - 100 MHz
set_property -dict { PACKAGE_PIN P10 IOSTANDARD LVCMOS33 } [get_ports clk]
create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports clk]

## Reset - Switch SW0
set_property -dict { PACKAGE_PIN F4 IOSTANDARD LVCMOS33 } [get_ports reset]

## LEDs - 4-bit Odd Counter
set_property -dict { PACKAGE_PIN F5 IOSTANDARD LVCMOS33 } [get_ports {led[0]}]
set_property -dict { PACKAGE_PIN G4 IOSTANDARD LVCMOS33 } [get_ports {led[1]}]
set_property -dict { PACKAGE_PIN H3 IOSTANDARD LVCMOS33 } [get_ports {led[2]}]
set_property -dict { PACKAGE_PIN J5 IOSTANDARD LVCMOS33 } [get_ports {led[3]}]
