//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2025.1 (lin64) Build 6140274 Wed May 21 22:58:25 MDT 2025
//Date        : Tue Dec 22 21:20:45 2026
//Host        : sulav-neupane-FPGAlab running 64-bit Ubuntu 24.04.5 LTS
//Command     : generate_target pll_design.bd
//Design      : pll_design
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "pll_design,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=pll_design,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=4,numReposBlks=4,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=1,numPkgbdBlks=0,bdsource=USER,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "pll_design.hwdef" *) 
module pll_design
   (CLK_IN1_D_0_clk_n,
    CLK_IN1_D_0_clk_p,
    led_0,
    resetn_0);
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 CLK_IN1_D_0 CLK_N" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK_IN1_D_0, CAN_DEBUG false, FREQ_HZ 100000000" *) input CLK_IN1_D_0_clk_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 CLK_IN1_D_0 CLK_P" *) input CLK_IN1_D_0_clk_p;
  output led_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RESETN_0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RESETN_0, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input resetn_0;

  wire CLK_IN1_D_0_clk_n;
  wire CLK_IN1_D_0_clk_p;
  wire clk_wiz_0_clk_out1;
  wire clk_wiz_0_locked;
  wire led_0;
  wire [0:0]proc_sys_reset_0_peripheral_aresetn;
  wire resetn_0;
  wire [0:0]xlconstant_0_dout;

  pll_design_clk_wiz_0_0 clk_wiz_0
       (.clk_in1_n(CLK_IN1_D_0_clk_n),
        .clk_in1_p(CLK_IN1_D_0_clk_p),
        .clk_out1(clk_wiz_0_clk_out1),
        .locked(clk_wiz_0_locked),
        .resetn(resetn_0));
  pll_design_led_counter_200_0_0 led_counter_200_0
       (.clk(clk_wiz_0_clk_out1),
        .led(led_0),
        .resetn(proc_sys_reset_0_peripheral_aresetn));
  pll_design_proc_sys_reset_0_0 proc_sys_reset_0
       (.aux_reset_in(xlconstant_0_dout),
        .dcm_locked(clk_wiz_0_locked),
        .ext_reset_in(resetn_0),
        .mb_debug_sys_rst(xlconstant_0_dout),
        .peripheral_aresetn(proc_sys_reset_0_peripheral_aresetn),
        .slowest_sync_clk(clk_wiz_0_clk_out1));
  pll_design_xlconstant_0_0 xlconstant_0
       (.dout(xlconstant_0_dout));
endmodule
