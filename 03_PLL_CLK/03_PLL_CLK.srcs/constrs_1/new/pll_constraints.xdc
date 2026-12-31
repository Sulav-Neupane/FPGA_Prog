# Differential clock
set_property PACKAGE_PIN D7 [get_ports CLK_IN1_D_0_clk_p]
set_property PACKAGE_PIN D6 [get_ports CLK_IN1_D_0_clk_n]
set_property IOSTANDARD LVDS [get_ports {CLK_IN1_D_0_clk_p CLK_IN1_D_0_clk_n}]

# Reset switch
set_property PACKAGE_PIN AB1 [get_ports resetn_0]
set_property IOSTANDARD LVCMOS12 [get_ports resetn_0]

# LED0
set_property PACKAGE_PIN AF5 [get_ports led_0]
set_property IOSTANDARD LVCMOS12 [get_ports led_0]