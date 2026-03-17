//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
//Date        : Tue Mar 10 12:05:19 2026
//Host        : Krishna running 64-bit major release  (build 9200)
//Command     : generate_target bd_0.bd
//Design      : bd_0
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "bd_0,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=bd_0,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=1,numReposBlks=1,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=1,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "bd_0.hwdef" *) 
module bd_0
   (U_scale,
    V_scale,
    Y_scale,
    ap_clk,
    ap_ctrl_done,
    ap_ctrl_idle,
    ap_ctrl_ready,
    ap_ctrl_start,
    ap_rst,
    in_channels_ch1_address0,
    in_channels_ch1_address1,
    in_channels_ch1_ce0,
    in_channels_ch1_ce1,
    in_channels_ch1_d0,
    in_channels_ch1_d1,
    in_channels_ch1_q0,
    in_channels_ch1_q1,
    in_channels_ch1_we0,
    in_channels_ch1_we1,
    in_channels_ch2_address0,
    in_channels_ch2_address1,
    in_channels_ch2_ce0,
    in_channels_ch2_ce1,
    in_channels_ch2_d0,
    in_channels_ch2_d1,
    in_channels_ch2_q0,
    in_channels_ch2_q1,
    in_channels_ch2_we0,
    in_channels_ch2_we1,
    in_channels_ch3_address0,
    in_channels_ch3_address1,
    in_channels_ch3_ce0,
    in_channels_ch3_ce1,
    in_channels_ch3_d0,
    in_channels_ch3_d1,
    in_channels_ch3_q0,
    in_channels_ch3_q1,
    in_channels_ch3_we0,
    in_channels_ch3_we1,
    in_height,
    in_width,
    out_channels_ch1_address0,
    out_channels_ch1_address1,
    out_channels_ch1_ce0,
    out_channels_ch1_ce1,
    out_channels_ch1_d0,
    out_channels_ch1_d1,
    out_channels_ch1_q0,
    out_channels_ch1_q1,
    out_channels_ch1_we0,
    out_channels_ch1_we1,
    out_channels_ch2_address0,
    out_channels_ch2_address1,
    out_channels_ch2_ce0,
    out_channels_ch2_ce1,
    out_channels_ch2_d0,
    out_channels_ch2_d1,
    out_channels_ch2_q0,
    out_channels_ch2_q1,
    out_channels_ch2_we0,
    out_channels_ch2_we1,
    out_channels_ch3_address0,
    out_channels_ch3_address1,
    out_channels_ch3_ce0,
    out_channels_ch3_ce1,
    out_channels_ch3_d0,
    out_channels_ch3_d1,
    out_channels_ch3_q0,
    out_channels_ch3_q1,
    out_channels_ch3_we0,
    out_channels_ch3_we1,
    out_height,
    out_height_ap_vld,
    out_width,
    out_width_ap_vld);
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.U_SCALE DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.U_SCALE, LAYERED_METADATA undef" *) input [7:0]U_scale;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.V_SCALE DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.V_SCALE, LAYERED_METADATA undef" *) input [7:0]V_scale;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.Y_SCALE DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.Y_SCALE, LAYERED_METADATA undef" *) input [7:0]Y_scale;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.AP_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.AP_CLK, ASSOCIATED_RESET ap_rst, CLK_DOMAIN bd_0_ap_clk_0, FREQ_HZ 100000000.0, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input ap_clk;
  (* X_INTERFACE_INFO = "xilinx.com:interface:acc_handshake:1.0 ap_ctrl " *) output ap_ctrl_done;
  (* X_INTERFACE_INFO = "xilinx.com:interface:acc_handshake:1.0 ap_ctrl " *) output ap_ctrl_idle;
  (* X_INTERFACE_INFO = "xilinx.com:interface:acc_handshake:1.0 ap_ctrl " *) output ap_ctrl_ready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:acc_handshake:1.0 ap_ctrl " *) input ap_ctrl_start;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.AP_RST RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.AP_RST, INSERT_VIP 0, POLARITY ACTIVE_HIGH" *) input ap_rst;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.IN_CHANNELS_CH1_ADDRESS0 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.IN_CHANNELS_CH1_ADDRESS0, LAYERED_METADATA undef" *) output [21:0]in_channels_ch1_address0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.IN_CHANNELS_CH1_ADDRESS1 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.IN_CHANNELS_CH1_ADDRESS1, LAYERED_METADATA undef" *) output [21:0]in_channels_ch1_address1;
  output in_channels_ch1_ce0;
  output in_channels_ch1_ce1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.IN_CHANNELS_CH1_D0 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.IN_CHANNELS_CH1_D0, LAYERED_METADATA undef" *) output [7:0]in_channels_ch1_d0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.IN_CHANNELS_CH1_D1 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.IN_CHANNELS_CH1_D1, LAYERED_METADATA undef" *) output [7:0]in_channels_ch1_d1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.IN_CHANNELS_CH1_Q0 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.IN_CHANNELS_CH1_Q0, LAYERED_METADATA undef" *) input [7:0]in_channels_ch1_q0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.IN_CHANNELS_CH1_Q1 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.IN_CHANNELS_CH1_Q1, LAYERED_METADATA undef" *) input [7:0]in_channels_ch1_q1;
  output in_channels_ch1_we0;
  output in_channels_ch1_we1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.IN_CHANNELS_CH2_ADDRESS0 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.IN_CHANNELS_CH2_ADDRESS0, LAYERED_METADATA undef" *) output [21:0]in_channels_ch2_address0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.IN_CHANNELS_CH2_ADDRESS1 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.IN_CHANNELS_CH2_ADDRESS1, LAYERED_METADATA undef" *) output [21:0]in_channels_ch2_address1;
  output in_channels_ch2_ce0;
  output in_channels_ch2_ce1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.IN_CHANNELS_CH2_D0 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.IN_CHANNELS_CH2_D0, LAYERED_METADATA undef" *) output [7:0]in_channels_ch2_d0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.IN_CHANNELS_CH2_D1 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.IN_CHANNELS_CH2_D1, LAYERED_METADATA undef" *) output [7:0]in_channels_ch2_d1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.IN_CHANNELS_CH2_Q0 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.IN_CHANNELS_CH2_Q0, LAYERED_METADATA undef" *) input [7:0]in_channels_ch2_q0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.IN_CHANNELS_CH2_Q1 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.IN_CHANNELS_CH2_Q1, LAYERED_METADATA undef" *) input [7:0]in_channels_ch2_q1;
  output in_channels_ch2_we0;
  output in_channels_ch2_we1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.IN_CHANNELS_CH3_ADDRESS0 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.IN_CHANNELS_CH3_ADDRESS0, LAYERED_METADATA undef" *) output [21:0]in_channels_ch3_address0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.IN_CHANNELS_CH3_ADDRESS1 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.IN_CHANNELS_CH3_ADDRESS1, LAYERED_METADATA undef" *) output [21:0]in_channels_ch3_address1;
  output in_channels_ch3_ce0;
  output in_channels_ch3_ce1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.IN_CHANNELS_CH3_D0 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.IN_CHANNELS_CH3_D0, LAYERED_METADATA undef" *) output [7:0]in_channels_ch3_d0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.IN_CHANNELS_CH3_D1 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.IN_CHANNELS_CH3_D1, LAYERED_METADATA undef" *) output [7:0]in_channels_ch3_d1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.IN_CHANNELS_CH3_Q0 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.IN_CHANNELS_CH3_Q0, LAYERED_METADATA undef" *) input [7:0]in_channels_ch3_q0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.IN_CHANNELS_CH3_Q1 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.IN_CHANNELS_CH3_Q1, LAYERED_METADATA undef" *) input [7:0]in_channels_ch3_q1;
  output in_channels_ch3_we0;
  output in_channels_ch3_we1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.IN_HEIGHT DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.IN_HEIGHT, LAYERED_METADATA undef" *) input [15:0]in_height;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.IN_WIDTH DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.IN_WIDTH, LAYERED_METADATA undef" *) input [15:0]in_width;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.OUT_CHANNELS_CH1_ADDRESS0 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.OUT_CHANNELS_CH1_ADDRESS0, LAYERED_METADATA undef" *) output [21:0]out_channels_ch1_address0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.OUT_CHANNELS_CH1_ADDRESS1 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.OUT_CHANNELS_CH1_ADDRESS1, LAYERED_METADATA undef" *) output [21:0]out_channels_ch1_address1;
  output out_channels_ch1_ce0;
  output out_channels_ch1_ce1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.OUT_CHANNELS_CH1_D0 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.OUT_CHANNELS_CH1_D0, LAYERED_METADATA undef" *) output [7:0]out_channels_ch1_d0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.OUT_CHANNELS_CH1_D1 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.OUT_CHANNELS_CH1_D1, LAYERED_METADATA undef" *) output [7:0]out_channels_ch1_d1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.OUT_CHANNELS_CH1_Q0 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.OUT_CHANNELS_CH1_Q0, LAYERED_METADATA undef" *) input [7:0]out_channels_ch1_q0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.OUT_CHANNELS_CH1_Q1 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.OUT_CHANNELS_CH1_Q1, LAYERED_METADATA undef" *) input [7:0]out_channels_ch1_q1;
  output out_channels_ch1_we0;
  output out_channels_ch1_we1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.OUT_CHANNELS_CH2_ADDRESS0 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.OUT_CHANNELS_CH2_ADDRESS0, LAYERED_METADATA undef" *) output [21:0]out_channels_ch2_address0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.OUT_CHANNELS_CH2_ADDRESS1 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.OUT_CHANNELS_CH2_ADDRESS1, LAYERED_METADATA undef" *) output [21:0]out_channels_ch2_address1;
  output out_channels_ch2_ce0;
  output out_channels_ch2_ce1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.OUT_CHANNELS_CH2_D0 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.OUT_CHANNELS_CH2_D0, LAYERED_METADATA undef" *) output [7:0]out_channels_ch2_d0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.OUT_CHANNELS_CH2_D1 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.OUT_CHANNELS_CH2_D1, LAYERED_METADATA undef" *) output [7:0]out_channels_ch2_d1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.OUT_CHANNELS_CH2_Q0 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.OUT_CHANNELS_CH2_Q0, LAYERED_METADATA undef" *) input [7:0]out_channels_ch2_q0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.OUT_CHANNELS_CH2_Q1 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.OUT_CHANNELS_CH2_Q1, LAYERED_METADATA undef" *) input [7:0]out_channels_ch2_q1;
  output out_channels_ch2_we0;
  output out_channels_ch2_we1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.OUT_CHANNELS_CH3_ADDRESS0 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.OUT_CHANNELS_CH3_ADDRESS0, LAYERED_METADATA undef" *) output [21:0]out_channels_ch3_address0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.OUT_CHANNELS_CH3_ADDRESS1 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.OUT_CHANNELS_CH3_ADDRESS1, LAYERED_METADATA undef" *) output [21:0]out_channels_ch3_address1;
  output out_channels_ch3_ce0;
  output out_channels_ch3_ce1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.OUT_CHANNELS_CH3_D0 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.OUT_CHANNELS_CH3_D0, LAYERED_METADATA undef" *) output [7:0]out_channels_ch3_d0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.OUT_CHANNELS_CH3_D1 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.OUT_CHANNELS_CH3_D1, LAYERED_METADATA undef" *) output [7:0]out_channels_ch3_d1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.OUT_CHANNELS_CH3_Q0 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.OUT_CHANNELS_CH3_Q0, LAYERED_METADATA undef" *) input [7:0]out_channels_ch3_q0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.OUT_CHANNELS_CH3_Q1 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.OUT_CHANNELS_CH3_Q1, LAYERED_METADATA undef" *) input [7:0]out_channels_ch3_q1;
  output out_channels_ch3_we0;
  output out_channels_ch3_we1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.OUT_HEIGHT DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.OUT_HEIGHT, LAYERED_METADATA undef" *) output [15:0]out_height;
  output out_height_ap_vld;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.OUT_WIDTH DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.OUT_WIDTH, LAYERED_METADATA undef" *) output [15:0]out_width;
  output out_width_ap_vld;

  wire [7:0]U_scale_0_1;
  wire [7:0]V_scale_0_1;
  wire [7:0]Y_scale_0_1;
  wire ap_clk_0_1;
  wire ap_ctrl_0_1_done;
  wire ap_ctrl_0_1_idle;
  wire ap_ctrl_0_1_ready;
  wire ap_ctrl_0_1_start;
  wire ap_rst_0_1;
  wire [21:0]hls_inst_in_channels_ch1_address0;
  wire [21:0]hls_inst_in_channels_ch1_address1;
  wire hls_inst_in_channels_ch1_ce0;
  wire hls_inst_in_channels_ch1_ce1;
  wire [7:0]hls_inst_in_channels_ch1_d0;
  wire [7:0]hls_inst_in_channels_ch1_d1;
  wire hls_inst_in_channels_ch1_we0;
  wire hls_inst_in_channels_ch1_we1;
  wire [21:0]hls_inst_in_channels_ch2_address0;
  wire [21:0]hls_inst_in_channels_ch2_address1;
  wire hls_inst_in_channels_ch2_ce0;
  wire hls_inst_in_channels_ch2_ce1;
  wire [7:0]hls_inst_in_channels_ch2_d0;
  wire [7:0]hls_inst_in_channels_ch2_d1;
  wire hls_inst_in_channels_ch2_we0;
  wire hls_inst_in_channels_ch2_we1;
  wire [21:0]hls_inst_in_channels_ch3_address0;
  wire [21:0]hls_inst_in_channels_ch3_address1;
  wire hls_inst_in_channels_ch3_ce0;
  wire hls_inst_in_channels_ch3_ce1;
  wire [7:0]hls_inst_in_channels_ch3_d0;
  wire [7:0]hls_inst_in_channels_ch3_d1;
  wire hls_inst_in_channels_ch3_we0;
  wire hls_inst_in_channels_ch3_we1;
  wire [21:0]hls_inst_out_channels_ch1_address0;
  wire [21:0]hls_inst_out_channels_ch1_address1;
  wire hls_inst_out_channels_ch1_ce0;
  wire hls_inst_out_channels_ch1_ce1;
  wire [7:0]hls_inst_out_channels_ch1_d0;
  wire [7:0]hls_inst_out_channels_ch1_d1;
  wire hls_inst_out_channels_ch1_we0;
  wire hls_inst_out_channels_ch1_we1;
  wire [21:0]hls_inst_out_channels_ch2_address0;
  wire [21:0]hls_inst_out_channels_ch2_address1;
  wire hls_inst_out_channels_ch2_ce0;
  wire hls_inst_out_channels_ch2_ce1;
  wire [7:0]hls_inst_out_channels_ch2_d0;
  wire [7:0]hls_inst_out_channels_ch2_d1;
  wire hls_inst_out_channels_ch2_we0;
  wire hls_inst_out_channels_ch2_we1;
  wire [21:0]hls_inst_out_channels_ch3_address0;
  wire [21:0]hls_inst_out_channels_ch3_address1;
  wire hls_inst_out_channels_ch3_ce0;
  wire hls_inst_out_channels_ch3_ce1;
  wire [7:0]hls_inst_out_channels_ch3_d0;
  wire [7:0]hls_inst_out_channels_ch3_d1;
  wire hls_inst_out_channels_ch3_we0;
  wire hls_inst_out_channels_ch3_we1;
  wire [15:0]hls_inst_out_height;
  wire hls_inst_out_height_ap_vld;
  wire [15:0]hls_inst_out_width;
  wire hls_inst_out_width_ap_vld;
  wire [7:0]in_channels_ch1_q0_0_1;
  wire [7:0]in_channels_ch1_q1_0_1;
  wire [7:0]in_channels_ch2_q0_0_1;
  wire [7:0]in_channels_ch2_q1_0_1;
  wire [7:0]in_channels_ch3_q0_0_1;
  wire [7:0]in_channels_ch3_q1_0_1;
  wire [15:0]in_height_0_1;
  wire [15:0]in_width_0_1;
  wire [7:0]out_channels_ch1_q0_0_1;
  wire [7:0]out_channels_ch1_q1_0_1;
  wire [7:0]out_channels_ch2_q0_0_1;
  wire [7:0]out_channels_ch2_q1_0_1;
  wire [7:0]out_channels_ch3_q0_0_1;
  wire [7:0]out_channels_ch3_q1_0_1;

  assign U_scale_0_1 = U_scale[7:0];
  assign V_scale_0_1 = V_scale[7:0];
  assign Y_scale_0_1 = Y_scale[7:0];
  assign ap_clk_0_1 = ap_clk;
  assign ap_ctrl_0_1_start = ap_ctrl_start;
  assign ap_ctrl_done = ap_ctrl_0_1_done;
  assign ap_ctrl_idle = ap_ctrl_0_1_idle;
  assign ap_ctrl_ready = ap_ctrl_0_1_ready;
  assign ap_rst_0_1 = ap_rst;
  assign in_channels_ch1_address0[21:0] = hls_inst_in_channels_ch1_address0;
  assign in_channels_ch1_address1[21:0] = hls_inst_in_channels_ch1_address1;
  assign in_channels_ch1_ce0 = hls_inst_in_channels_ch1_ce0;
  assign in_channels_ch1_ce1 = hls_inst_in_channels_ch1_ce1;
  assign in_channels_ch1_d0[7:0] = hls_inst_in_channels_ch1_d0;
  assign in_channels_ch1_d1[7:0] = hls_inst_in_channels_ch1_d1;
  assign in_channels_ch1_q0_0_1 = in_channels_ch1_q0[7:0];
  assign in_channels_ch1_q1_0_1 = in_channels_ch1_q1[7:0];
  assign in_channels_ch1_we0 = hls_inst_in_channels_ch1_we0;
  assign in_channels_ch1_we1 = hls_inst_in_channels_ch1_we1;
  assign in_channels_ch2_address0[21:0] = hls_inst_in_channels_ch2_address0;
  assign in_channels_ch2_address1[21:0] = hls_inst_in_channels_ch2_address1;
  assign in_channels_ch2_ce0 = hls_inst_in_channels_ch2_ce0;
  assign in_channels_ch2_ce1 = hls_inst_in_channels_ch2_ce1;
  assign in_channels_ch2_d0[7:0] = hls_inst_in_channels_ch2_d0;
  assign in_channels_ch2_d1[7:0] = hls_inst_in_channels_ch2_d1;
  assign in_channels_ch2_q0_0_1 = in_channels_ch2_q0[7:0];
  assign in_channels_ch2_q1_0_1 = in_channels_ch2_q1[7:0];
  assign in_channels_ch2_we0 = hls_inst_in_channels_ch2_we0;
  assign in_channels_ch2_we1 = hls_inst_in_channels_ch2_we1;
  assign in_channels_ch3_address0[21:0] = hls_inst_in_channels_ch3_address0;
  assign in_channels_ch3_address1[21:0] = hls_inst_in_channels_ch3_address1;
  assign in_channels_ch3_ce0 = hls_inst_in_channels_ch3_ce0;
  assign in_channels_ch3_ce1 = hls_inst_in_channels_ch3_ce1;
  assign in_channels_ch3_d0[7:0] = hls_inst_in_channels_ch3_d0;
  assign in_channels_ch3_d1[7:0] = hls_inst_in_channels_ch3_d1;
  assign in_channels_ch3_q0_0_1 = in_channels_ch3_q0[7:0];
  assign in_channels_ch3_q1_0_1 = in_channels_ch3_q1[7:0];
  assign in_channels_ch3_we0 = hls_inst_in_channels_ch3_we0;
  assign in_channels_ch3_we1 = hls_inst_in_channels_ch3_we1;
  assign in_height_0_1 = in_height[15:0];
  assign in_width_0_1 = in_width[15:0];
  assign out_channels_ch1_address0[21:0] = hls_inst_out_channels_ch1_address0;
  assign out_channels_ch1_address1[21:0] = hls_inst_out_channels_ch1_address1;
  assign out_channels_ch1_ce0 = hls_inst_out_channels_ch1_ce0;
  assign out_channels_ch1_ce1 = hls_inst_out_channels_ch1_ce1;
  assign out_channels_ch1_d0[7:0] = hls_inst_out_channels_ch1_d0;
  assign out_channels_ch1_d1[7:0] = hls_inst_out_channels_ch1_d1;
  assign out_channels_ch1_q0_0_1 = out_channels_ch1_q0[7:0];
  assign out_channels_ch1_q1_0_1 = out_channels_ch1_q1[7:0];
  assign out_channels_ch1_we0 = hls_inst_out_channels_ch1_we0;
  assign out_channels_ch1_we1 = hls_inst_out_channels_ch1_we1;
  assign out_channels_ch2_address0[21:0] = hls_inst_out_channels_ch2_address0;
  assign out_channels_ch2_address1[21:0] = hls_inst_out_channels_ch2_address1;
  assign out_channels_ch2_ce0 = hls_inst_out_channels_ch2_ce0;
  assign out_channels_ch2_ce1 = hls_inst_out_channels_ch2_ce1;
  assign out_channels_ch2_d0[7:0] = hls_inst_out_channels_ch2_d0;
  assign out_channels_ch2_d1[7:0] = hls_inst_out_channels_ch2_d1;
  assign out_channels_ch2_q0_0_1 = out_channels_ch2_q0[7:0];
  assign out_channels_ch2_q1_0_1 = out_channels_ch2_q1[7:0];
  assign out_channels_ch2_we0 = hls_inst_out_channels_ch2_we0;
  assign out_channels_ch2_we1 = hls_inst_out_channels_ch2_we1;
  assign out_channels_ch3_address0[21:0] = hls_inst_out_channels_ch3_address0;
  assign out_channels_ch3_address1[21:0] = hls_inst_out_channels_ch3_address1;
  assign out_channels_ch3_ce0 = hls_inst_out_channels_ch3_ce0;
  assign out_channels_ch3_ce1 = hls_inst_out_channels_ch3_ce1;
  assign out_channels_ch3_d0[7:0] = hls_inst_out_channels_ch3_d0;
  assign out_channels_ch3_d1[7:0] = hls_inst_out_channels_ch3_d1;
  assign out_channels_ch3_q0_0_1 = out_channels_ch3_q0[7:0];
  assign out_channels_ch3_q1_0_1 = out_channels_ch3_q1[7:0];
  assign out_channels_ch3_we0 = hls_inst_out_channels_ch3_we0;
  assign out_channels_ch3_we1 = hls_inst_out_channels_ch3_we1;
  assign out_height[15:0] = hls_inst_out_height;
  assign out_height_ap_vld = hls_inst_out_height_ap_vld;
  assign out_width[15:0] = hls_inst_out_width;
  assign out_width_ap_vld = hls_inst_out_width_ap_vld;
  bd_0_hls_inst_0 hls_inst
       (.U_scale(U_scale_0_1),
        .V_scale(V_scale_0_1),
        .Y_scale(Y_scale_0_1),
        .ap_clk(ap_clk_0_1),
        .ap_done(ap_ctrl_0_1_done),
        .ap_idle(ap_ctrl_0_1_idle),
        .ap_ready(ap_ctrl_0_1_ready),
        .ap_rst(ap_rst_0_1),
        .ap_start(ap_ctrl_0_1_start),
        .in_channels_ch1_address0(hls_inst_in_channels_ch1_address0),
        .in_channels_ch1_address1(hls_inst_in_channels_ch1_address1),
        .in_channels_ch1_ce0(hls_inst_in_channels_ch1_ce0),
        .in_channels_ch1_ce1(hls_inst_in_channels_ch1_ce1),
        .in_channels_ch1_d0(hls_inst_in_channels_ch1_d0),
        .in_channels_ch1_d1(hls_inst_in_channels_ch1_d1),
        .in_channels_ch1_q0(in_channels_ch1_q0_0_1),
        .in_channels_ch1_q1(in_channels_ch1_q1_0_1),
        .in_channels_ch1_we0(hls_inst_in_channels_ch1_we0),
        .in_channels_ch1_we1(hls_inst_in_channels_ch1_we1),
        .in_channels_ch2_address0(hls_inst_in_channels_ch2_address0),
        .in_channels_ch2_address1(hls_inst_in_channels_ch2_address1),
        .in_channels_ch2_ce0(hls_inst_in_channels_ch2_ce0),
        .in_channels_ch2_ce1(hls_inst_in_channels_ch2_ce1),
        .in_channels_ch2_d0(hls_inst_in_channels_ch2_d0),
        .in_channels_ch2_d1(hls_inst_in_channels_ch2_d1),
        .in_channels_ch2_q0(in_channels_ch2_q0_0_1),
        .in_channels_ch2_q1(in_channels_ch2_q1_0_1),
        .in_channels_ch2_we0(hls_inst_in_channels_ch2_we0),
        .in_channels_ch2_we1(hls_inst_in_channels_ch2_we1),
        .in_channels_ch3_address0(hls_inst_in_channels_ch3_address0),
        .in_channels_ch3_address1(hls_inst_in_channels_ch3_address1),
        .in_channels_ch3_ce0(hls_inst_in_channels_ch3_ce0),
        .in_channels_ch3_ce1(hls_inst_in_channels_ch3_ce1),
        .in_channels_ch3_d0(hls_inst_in_channels_ch3_d0),
        .in_channels_ch3_d1(hls_inst_in_channels_ch3_d1),
        .in_channels_ch3_q0(in_channels_ch3_q0_0_1),
        .in_channels_ch3_q1(in_channels_ch3_q1_0_1),
        .in_channels_ch3_we0(hls_inst_in_channels_ch3_we0),
        .in_channels_ch3_we1(hls_inst_in_channels_ch3_we1),
        .in_height(in_height_0_1),
        .in_width(in_width_0_1),
        .out_channels_ch1_address0(hls_inst_out_channels_ch1_address0),
        .out_channels_ch1_address1(hls_inst_out_channels_ch1_address1),
        .out_channels_ch1_ce0(hls_inst_out_channels_ch1_ce0),
        .out_channels_ch1_ce1(hls_inst_out_channels_ch1_ce1),
        .out_channels_ch1_d0(hls_inst_out_channels_ch1_d0),
        .out_channels_ch1_d1(hls_inst_out_channels_ch1_d1),
        .out_channels_ch1_q0(out_channels_ch1_q0_0_1),
        .out_channels_ch1_q1(out_channels_ch1_q1_0_1),
        .out_channels_ch1_we0(hls_inst_out_channels_ch1_we0),
        .out_channels_ch1_we1(hls_inst_out_channels_ch1_we1),
        .out_channels_ch2_address0(hls_inst_out_channels_ch2_address0),
        .out_channels_ch2_address1(hls_inst_out_channels_ch2_address1),
        .out_channels_ch2_ce0(hls_inst_out_channels_ch2_ce0),
        .out_channels_ch2_ce1(hls_inst_out_channels_ch2_ce1),
        .out_channels_ch2_d0(hls_inst_out_channels_ch2_d0),
        .out_channels_ch2_d1(hls_inst_out_channels_ch2_d1),
        .out_channels_ch2_q0(out_channels_ch2_q0_0_1),
        .out_channels_ch2_q1(out_channels_ch2_q1_0_1),
        .out_channels_ch2_we0(hls_inst_out_channels_ch2_we0),
        .out_channels_ch2_we1(hls_inst_out_channels_ch2_we1),
        .out_channels_ch3_address0(hls_inst_out_channels_ch3_address0),
        .out_channels_ch3_address1(hls_inst_out_channels_ch3_address1),
        .out_channels_ch3_ce0(hls_inst_out_channels_ch3_ce0),
        .out_channels_ch3_ce1(hls_inst_out_channels_ch3_ce1),
        .out_channels_ch3_d0(hls_inst_out_channels_ch3_d0),
        .out_channels_ch3_d1(hls_inst_out_channels_ch3_d1),
        .out_channels_ch3_q0(out_channels_ch3_q0_0_1),
        .out_channels_ch3_q1(out_channels_ch3_q1_0_1),
        .out_channels_ch3_we0(hls_inst_out_channels_ch3_we0),
        .out_channels_ch3_we1(hls_inst_out_channels_ch3_we1),
        .out_height(hls_inst_out_height),
        .out_height_ap_vld(hls_inst_out_height_ap_vld),
        .out_width(hls_inst_out_width),
        .out_width_ap_vld(hls_inst_out_width_ap_vld));
endmodule
