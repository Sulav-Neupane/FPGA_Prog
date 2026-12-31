# Differential clock inputs
set_property PACKAGE_PIN D7 [get_ports clk_p]
set_property PACKAGE_PIN D6 [get_ports clk_n]
set_property IOSTANDARD LVDS [get_ports {clk_p clk_n}]

# 100 MHz clock timing constraint
create_clock -name pl_clk -period 10.000 [get_ports clk_p]

# Reset switch SW0
set_property PACKAGE_PIN AB1 [get_ports resetn]
set_property IOSTANDARD LVCMOS12 [get_ports resetn]

# User LED0
set_property PACKAGE_PIN AF5 [get_ports led]
set_property IOSTANDARD LVCMOS12 [get_ports led]