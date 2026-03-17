// (c) Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// (c) Copyright 2022-2026 Advanced Micro Devices, Inc. All rights reserved.
// 
// This file contains confidential and proprietary information
// of AMD and is protected under U.S. and international copyright
// and other intellectual property laws.
// 
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// AMD, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) AMD shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or AMD had been advised of the
// possibility of the same.
// 
// CRITICAL APPLICATIONS
// AMD products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of AMD products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
// 
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
// 
// DO NOT MODIFY THIS FILE.


// IP VLNV: xilinx.com:hls:yuv_filter:1.0
// IP Revision: 2114514844

(* X_CORE_INFO = "yuv_filter,Vivado 2023.1" *)
(* CHECK_LICENSE_TYPE = "bd_0_hls_inst_0,yuv_filter,{}" *)
(* CORE_GENERATION_INFO = "bd_0_hls_inst_0,yuv_filter,{x_ipProduct=Vivado 2023.1,x_ipVendor=xilinx.com,x_ipLibrary=hls,x_ipName=yuv_filter,x_ipVersion=1.0,x_ipCoreRevision=2114514844,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *)
(* IP_DEFINITION_SOURCE = "HLS" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module bd_0_hls_inst_0 (
  in_channels_ch1_ce0,
  in_channels_ch1_we0,
  in_channels_ch1_ce1,
  in_channels_ch1_we1,
  in_channels_ch2_ce0,
  in_channels_ch2_we0,
  in_channels_ch2_ce1,
  in_channels_ch2_we1,
  in_channels_ch3_ce0,
  in_channels_ch3_we0,
  in_channels_ch3_ce1,
  in_channels_ch3_we1,
  out_channels_ch1_ce0,
  out_channels_ch1_we0,
  out_channels_ch1_ce1,
  out_channels_ch1_we1,
  out_channels_ch2_ce0,
  out_channels_ch2_we0,
  out_channels_ch2_ce1,
  out_channels_ch2_we1,
  out_channels_ch3_ce0,
  out_channels_ch3_we0,
  out_channels_ch3_ce1,
  out_channels_ch3_we1,
  out_width_ap_vld,
  out_height_ap_vld,
  in_channels_ch1_address0,
  in_channels_ch1_d0,
  in_channels_ch1_q0,
  in_channels_ch1_address1,
  in_channels_ch1_d1,
  in_channels_ch1_q1,
  in_channels_ch2_address0,
  in_channels_ch2_d0,
  in_channels_ch2_q0,
  in_channels_ch2_address1,
  in_channels_ch2_d1,
  in_channels_ch2_q1,
  in_channels_ch3_address0,
  in_channels_ch3_d0,
  in_channels_ch3_q0,
  in_channels_ch3_address1,
  in_channels_ch3_d1,
  in_channels_ch3_q1,
  in_width,
  in_height,
  out_channels_ch1_address0,
  out_channels_ch1_d0,
  out_channels_ch1_q0,
  out_channels_ch1_address1,
  out_channels_ch1_d1,
  out_channels_ch1_q1,
  out_channels_ch2_address0,
  out_channels_ch2_d0,
  out_channels_ch2_q0,
  out_channels_ch2_address1,
  out_channels_ch2_d1,
  out_channels_ch2_q1,
  out_channels_ch3_address0,
  out_channels_ch3_d0,
  out_channels_ch3_q0,
  out_channels_ch3_address1,
  out_channels_ch3_d1,
  out_channels_ch3_q1,
  out_width,
  out_height,
  Y_scale,
  U_scale,
  V_scale,
  ap_clk,
  ap_rst,
  ap_start,
  ap_done,
  ap_ready,
  ap_idle
);

output wire in_channels_ch1_ce0;
output wire in_channels_ch1_we0;
output wire in_channels_ch1_ce1;
output wire in_channels_ch1_we1;
output wire in_channels_ch2_ce0;
output wire in_channels_ch2_we0;
output wire in_channels_ch2_ce1;
output wire in_channels_ch2_we1;
output wire in_channels_ch3_ce0;
output wire in_channels_ch3_we0;
output wire in_channels_ch3_ce1;
output wire in_channels_ch3_we1;
output wire out_channels_ch1_ce0;
output wire out_channels_ch1_we0;
output wire out_channels_ch1_ce1;
output wire out_channels_ch1_we1;
output wire out_channels_ch2_ce0;
output wire out_channels_ch2_we0;
output wire out_channels_ch2_ce1;
output wire out_channels_ch2_we1;
output wire out_channels_ch3_ce0;
output wire out_channels_ch3_we0;
output wire out_channels_ch3_ce1;
output wire out_channels_ch3_we1;
output wire out_width_ap_vld;
output wire out_height_ap_vld;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_channels_ch1_address0, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 in_channels_ch1_address0 DATA" *)
output wire [21 : 0] in_channels_ch1_address0;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_channels_ch1_d0, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 in_channels_ch1_d0 DATA" *)
output wire [7 : 0] in_channels_ch1_d0;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_channels_ch1_q0, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 in_channels_ch1_q0 DATA" *)
input wire [7 : 0] in_channels_ch1_q0;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_channels_ch1_address1, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 in_channels_ch1_address1 DATA" *)
output wire [21 : 0] in_channels_ch1_address1;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_channels_ch1_d1, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 in_channels_ch1_d1 DATA" *)
output wire [7 : 0] in_channels_ch1_d1;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_channels_ch1_q1, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 in_channels_ch1_q1 DATA" *)
input wire [7 : 0] in_channels_ch1_q1;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_channels_ch2_address0, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 in_channels_ch2_address0 DATA" *)
output wire [21 : 0] in_channels_ch2_address0;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_channels_ch2_d0, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 in_channels_ch2_d0 DATA" *)
output wire [7 : 0] in_channels_ch2_d0;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_channels_ch2_q0, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 in_channels_ch2_q0 DATA" *)
input wire [7 : 0] in_channels_ch2_q0;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_channels_ch2_address1, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 in_channels_ch2_address1 DATA" *)
output wire [21 : 0] in_channels_ch2_address1;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_channels_ch2_d1, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 in_channels_ch2_d1 DATA" *)
output wire [7 : 0] in_channels_ch2_d1;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_channels_ch2_q1, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 in_channels_ch2_q1 DATA" *)
input wire [7 : 0] in_channels_ch2_q1;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_channels_ch3_address0, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 in_channels_ch3_address0 DATA" *)
output wire [21 : 0] in_channels_ch3_address0;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_channels_ch3_d0, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 in_channels_ch3_d0 DATA" *)
output wire [7 : 0] in_channels_ch3_d0;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_channels_ch3_q0, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 in_channels_ch3_q0 DATA" *)
input wire [7 : 0] in_channels_ch3_q0;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_channels_ch3_address1, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 in_channels_ch3_address1 DATA" *)
output wire [21 : 0] in_channels_ch3_address1;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_channels_ch3_d1, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 in_channels_ch3_d1 DATA" *)
output wire [7 : 0] in_channels_ch3_d1;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_channels_ch3_q1, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 in_channels_ch3_q1 DATA" *)
input wire [7 : 0] in_channels_ch3_q1;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_width, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 in_width DATA" *)
input wire [15 : 0] in_width;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_height, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 in_height DATA" *)
input wire [15 : 0] in_height;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_channels_ch1_address0, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 out_channels_ch1_address0 DATA" *)
output wire [21 : 0] out_channels_ch1_address0;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_channels_ch1_d0, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 out_channels_ch1_d0 DATA" *)
output wire [7 : 0] out_channels_ch1_d0;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_channels_ch1_q0, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 out_channels_ch1_q0 DATA" *)
input wire [7 : 0] out_channels_ch1_q0;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_channels_ch1_address1, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 out_channels_ch1_address1 DATA" *)
output wire [21 : 0] out_channels_ch1_address1;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_channels_ch1_d1, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 out_channels_ch1_d1 DATA" *)
output wire [7 : 0] out_channels_ch1_d1;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_channels_ch1_q1, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 out_channels_ch1_q1 DATA" *)
input wire [7 : 0] out_channels_ch1_q1;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_channels_ch2_address0, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 out_channels_ch2_address0 DATA" *)
output wire [21 : 0] out_channels_ch2_address0;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_channels_ch2_d0, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 out_channels_ch2_d0 DATA" *)
output wire [7 : 0] out_channels_ch2_d0;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_channels_ch2_q0, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 out_channels_ch2_q0 DATA" *)
input wire [7 : 0] out_channels_ch2_q0;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_channels_ch2_address1, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 out_channels_ch2_address1 DATA" *)
output wire [21 : 0] out_channels_ch2_address1;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_channels_ch2_d1, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 out_channels_ch2_d1 DATA" *)
output wire [7 : 0] out_channels_ch2_d1;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_channels_ch2_q1, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 out_channels_ch2_q1 DATA" *)
input wire [7 : 0] out_channels_ch2_q1;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_channels_ch3_address0, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 out_channels_ch3_address0 DATA" *)
output wire [21 : 0] out_channels_ch3_address0;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_channels_ch3_d0, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 out_channels_ch3_d0 DATA" *)
output wire [7 : 0] out_channels_ch3_d0;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_channels_ch3_q0, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 out_channels_ch3_q0 DATA" *)
input wire [7 : 0] out_channels_ch3_q0;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_channels_ch3_address1, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 out_channels_ch3_address1 DATA" *)
output wire [21 : 0] out_channels_ch3_address1;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_channels_ch3_d1, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 out_channels_ch3_d1 DATA" *)
output wire [7 : 0] out_channels_ch3_d1;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_channels_ch3_q1, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 out_channels_ch3_q1 DATA" *)
input wire [7 : 0] out_channels_ch3_q1;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_width, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 out_width DATA" *)
output wire [15 : 0] out_width;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_height, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 out_height DATA" *)
output wire [15 : 0] out_height;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME Y_scale, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 Y_scale DATA" *)
input wire [7 : 0] Y_scale;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME U_scale, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 U_scale DATA" *)
input wire [7 : 0] U_scale;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME V_scale, LAYERED_METADATA undef" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 V_scale DATA" *)
input wire [7 : 0] V_scale;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME ap_clk, ASSOCIATED_RESET ap_rst, FREQ_HZ 100000000.0, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_0_ap_clk_0, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 ap_clk CLK" *)
input wire ap_clk;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME ap_rst, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 ap_rst RST" *)
input wire ap_rst;
(* X_INTERFACE_INFO = "xilinx.com:interface:acc_handshake:1.0 ap_ctrl start" *)
input wire ap_start;
(* X_INTERFACE_INFO = "xilinx.com:interface:acc_handshake:1.0 ap_ctrl done" *)
output wire ap_done;
(* X_INTERFACE_INFO = "xilinx.com:interface:acc_handshake:1.0 ap_ctrl ready" *)
output wire ap_ready;
(* X_INTERFACE_INFO = "xilinx.com:interface:acc_handshake:1.0 ap_ctrl idle" *)
output wire ap_idle;

(* SDX_KERNEL = "true" *)
(* SDX_KERNEL_TYPE = "hls" *)
(* SDX_KERNEL_SYNTH_INST = "inst" *)
  yuv_filter inst (
    .in_channels_ch1_ce0(in_channels_ch1_ce0),
    .in_channels_ch1_we0(in_channels_ch1_we0),
    .in_channels_ch1_ce1(in_channels_ch1_ce1),
    .in_channels_ch1_we1(in_channels_ch1_we1),
    .in_channels_ch2_ce0(in_channels_ch2_ce0),
    .in_channels_ch2_we0(in_channels_ch2_we0),
    .in_channels_ch2_ce1(in_channels_ch2_ce1),
    .in_channels_ch2_we1(in_channels_ch2_we1),
    .in_channels_ch3_ce0(in_channels_ch3_ce0),
    .in_channels_ch3_we0(in_channels_ch3_we0),
    .in_channels_ch3_ce1(in_channels_ch3_ce1),
    .in_channels_ch3_we1(in_channels_ch3_we1),
    .out_channels_ch1_ce0(out_channels_ch1_ce0),
    .out_channels_ch1_we0(out_channels_ch1_we0),
    .out_channels_ch1_ce1(out_channels_ch1_ce1),
    .out_channels_ch1_we1(out_channels_ch1_we1),
    .out_channels_ch2_ce0(out_channels_ch2_ce0),
    .out_channels_ch2_we0(out_channels_ch2_we0),
    .out_channels_ch2_ce1(out_channels_ch2_ce1),
    .out_channels_ch2_we1(out_channels_ch2_we1),
    .out_channels_ch3_ce0(out_channels_ch3_ce0),
    .out_channels_ch3_we0(out_channels_ch3_we0),
    .out_channels_ch3_ce1(out_channels_ch3_ce1),
    .out_channels_ch3_we1(out_channels_ch3_we1),
    .out_width_ap_vld(out_width_ap_vld),
    .out_height_ap_vld(out_height_ap_vld),
    .in_channels_ch1_address0(in_channels_ch1_address0),
    .in_channels_ch1_d0(in_channels_ch1_d0),
    .in_channels_ch1_q0(in_channels_ch1_q0),
    .in_channels_ch1_address1(in_channels_ch1_address1),
    .in_channels_ch1_d1(in_channels_ch1_d1),
    .in_channels_ch1_q1(in_channels_ch1_q1),
    .in_channels_ch2_address0(in_channels_ch2_address0),
    .in_channels_ch2_d0(in_channels_ch2_d0),
    .in_channels_ch2_q0(in_channels_ch2_q0),
    .in_channels_ch2_address1(in_channels_ch2_address1),
    .in_channels_ch2_d1(in_channels_ch2_d1),
    .in_channels_ch2_q1(in_channels_ch2_q1),
    .in_channels_ch3_address0(in_channels_ch3_address0),
    .in_channels_ch3_d0(in_channels_ch3_d0),
    .in_channels_ch3_q0(in_channels_ch3_q0),
    .in_channels_ch3_address1(in_channels_ch3_address1),
    .in_channels_ch3_d1(in_channels_ch3_d1),
    .in_channels_ch3_q1(in_channels_ch3_q1),
    .in_width(in_width),
    .in_height(in_height),
    .out_channels_ch1_address0(out_channels_ch1_address0),
    .out_channels_ch1_d0(out_channels_ch1_d0),
    .out_channels_ch1_q0(out_channels_ch1_q0),
    .out_channels_ch1_address1(out_channels_ch1_address1),
    .out_channels_ch1_d1(out_channels_ch1_d1),
    .out_channels_ch1_q1(out_channels_ch1_q1),
    .out_channels_ch2_address0(out_channels_ch2_address0),
    .out_channels_ch2_d0(out_channels_ch2_d0),
    .out_channels_ch2_q0(out_channels_ch2_q0),
    .out_channels_ch2_address1(out_channels_ch2_address1),
    .out_channels_ch2_d1(out_channels_ch2_d1),
    .out_channels_ch2_q1(out_channels_ch2_q1),
    .out_channels_ch3_address0(out_channels_ch3_address0),
    .out_channels_ch3_d0(out_channels_ch3_d0),
    .out_channels_ch3_q0(out_channels_ch3_q0),
    .out_channels_ch3_address1(out_channels_ch3_address1),
    .out_channels_ch3_d1(out_channels_ch3_d1),
    .out_channels_ch3_q1(out_channels_ch3_q1),
    .out_width(out_width),
    .out_height(out_height),
    .Y_scale(Y_scale),
    .U_scale(U_scale),
    .V_scale(V_scale),
    .ap_clk(ap_clk),
    .ap_rst(ap_rst),
    .ap_start(ap_start),
    .ap_done(ap_done),
    .ap_ready(ap_ready),
    .ap_idle(ap_idle)
  );
endmodule
