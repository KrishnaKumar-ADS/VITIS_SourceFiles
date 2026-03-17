//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
//Date        : Tue Mar 10 12:05:19 2026
//Host        : Krishna running 64-bit major release  (build 9200)
//Command     : generate_target bd_0_wrapper.bd
//Design      : bd_0_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module bd_0_wrapper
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
  input [7:0]U_scale;
  input [7:0]V_scale;
  input [7:0]Y_scale;
  input ap_clk;
  output ap_ctrl_done;
  output ap_ctrl_idle;
  output ap_ctrl_ready;
  input ap_ctrl_start;
  input ap_rst;
  output [21:0]in_channels_ch1_address0;
  output [21:0]in_channels_ch1_address1;
  output in_channels_ch1_ce0;
  output in_channels_ch1_ce1;
  output [7:0]in_channels_ch1_d0;
  output [7:0]in_channels_ch1_d1;
  input [7:0]in_channels_ch1_q0;
  input [7:0]in_channels_ch1_q1;
  output in_channels_ch1_we0;
  output in_channels_ch1_we1;
  output [21:0]in_channels_ch2_address0;
  output [21:0]in_channels_ch2_address1;
  output in_channels_ch2_ce0;
  output in_channels_ch2_ce1;
  output [7:0]in_channels_ch2_d0;
  output [7:0]in_channels_ch2_d1;
  input [7:0]in_channels_ch2_q0;
  input [7:0]in_channels_ch2_q1;
  output in_channels_ch2_we0;
  output in_channels_ch2_we1;
  output [21:0]in_channels_ch3_address0;
  output [21:0]in_channels_ch3_address1;
  output in_channels_ch3_ce0;
  output in_channels_ch3_ce1;
  output [7:0]in_channels_ch3_d0;
  output [7:0]in_channels_ch3_d1;
  input [7:0]in_channels_ch3_q0;
  input [7:0]in_channels_ch3_q1;
  output in_channels_ch3_we0;
  output in_channels_ch3_we1;
  input [15:0]in_height;
  input [15:0]in_width;
  output [21:0]out_channels_ch1_address0;
  output [21:0]out_channels_ch1_address1;
  output out_channels_ch1_ce0;
  output out_channels_ch1_ce1;
  output [7:0]out_channels_ch1_d0;
  output [7:0]out_channels_ch1_d1;
  input [7:0]out_channels_ch1_q0;
  input [7:0]out_channels_ch1_q1;
  output out_channels_ch1_we0;
  output out_channels_ch1_we1;
  output [21:0]out_channels_ch2_address0;
  output [21:0]out_channels_ch2_address1;
  output out_channels_ch2_ce0;
  output out_channels_ch2_ce1;
  output [7:0]out_channels_ch2_d0;
  output [7:0]out_channels_ch2_d1;
  input [7:0]out_channels_ch2_q0;
  input [7:0]out_channels_ch2_q1;
  output out_channels_ch2_we0;
  output out_channels_ch2_we1;
  output [21:0]out_channels_ch3_address0;
  output [21:0]out_channels_ch3_address1;
  output out_channels_ch3_ce0;
  output out_channels_ch3_ce1;
  output [7:0]out_channels_ch3_d0;
  output [7:0]out_channels_ch3_d1;
  input [7:0]out_channels_ch3_q0;
  input [7:0]out_channels_ch3_q1;
  output out_channels_ch3_we0;
  output out_channels_ch3_we1;
  output [15:0]out_height;
  output out_height_ap_vld;
  output [15:0]out_width;
  output out_width_ap_vld;

  wire [7:0]U_scale;
  wire [7:0]V_scale;
  wire [7:0]Y_scale;
  wire ap_clk;
  wire ap_ctrl_done;
  wire ap_ctrl_idle;
  wire ap_ctrl_ready;
  wire ap_ctrl_start;
  wire ap_rst;
  wire [21:0]in_channels_ch1_address0;
  wire [21:0]in_channels_ch1_address1;
  wire in_channels_ch1_ce0;
  wire in_channels_ch1_ce1;
  wire [7:0]in_channels_ch1_d0;
  wire [7:0]in_channels_ch1_d1;
  wire [7:0]in_channels_ch1_q0;
  wire [7:0]in_channels_ch1_q1;
  wire in_channels_ch1_we0;
  wire in_channels_ch1_we1;
  wire [21:0]in_channels_ch2_address0;
  wire [21:0]in_channels_ch2_address1;
  wire in_channels_ch2_ce0;
  wire in_channels_ch2_ce1;
  wire [7:0]in_channels_ch2_d0;
  wire [7:0]in_channels_ch2_d1;
  wire [7:0]in_channels_ch2_q0;
  wire [7:0]in_channels_ch2_q1;
  wire in_channels_ch2_we0;
  wire in_channels_ch2_we1;
  wire [21:0]in_channels_ch3_address0;
  wire [21:0]in_channels_ch3_address1;
  wire in_channels_ch3_ce0;
  wire in_channels_ch3_ce1;
  wire [7:0]in_channels_ch3_d0;
  wire [7:0]in_channels_ch3_d1;
  wire [7:0]in_channels_ch3_q0;
  wire [7:0]in_channels_ch3_q1;
  wire in_channels_ch3_we0;
  wire in_channels_ch3_we1;
  wire [15:0]in_height;
  wire [15:0]in_width;
  wire [21:0]out_channels_ch1_address0;
  wire [21:0]out_channels_ch1_address1;
  wire out_channels_ch1_ce0;
  wire out_channels_ch1_ce1;
  wire [7:0]out_channels_ch1_d0;
  wire [7:0]out_channels_ch1_d1;
  wire [7:0]out_channels_ch1_q0;
  wire [7:0]out_channels_ch1_q1;
  wire out_channels_ch1_we0;
  wire out_channels_ch1_we1;
  wire [21:0]out_channels_ch2_address0;
  wire [21:0]out_channels_ch2_address1;
  wire out_channels_ch2_ce0;
  wire out_channels_ch2_ce1;
  wire [7:0]out_channels_ch2_d0;
  wire [7:0]out_channels_ch2_d1;
  wire [7:0]out_channels_ch2_q0;
  wire [7:0]out_channels_ch2_q1;
  wire out_channels_ch2_we0;
  wire out_channels_ch2_we1;
  wire [21:0]out_channels_ch3_address0;
  wire [21:0]out_channels_ch3_address1;
  wire out_channels_ch3_ce0;
  wire out_channels_ch3_ce1;
  wire [7:0]out_channels_ch3_d0;
  wire [7:0]out_channels_ch3_d1;
  wire [7:0]out_channels_ch3_q0;
  wire [7:0]out_channels_ch3_q1;
  wire out_channels_ch3_we0;
  wire out_channels_ch3_we1;
  wire [15:0]out_height;
  wire out_height_ap_vld;
  wire [15:0]out_width;
  wire out_width_ap_vld;

  bd_0 bd_0_i
       (.U_scale(U_scale),
        .V_scale(V_scale),
        .Y_scale(Y_scale),
        .ap_clk(ap_clk),
        .ap_ctrl_done(ap_ctrl_done),
        .ap_ctrl_idle(ap_ctrl_idle),
        .ap_ctrl_ready(ap_ctrl_ready),
        .ap_ctrl_start(ap_ctrl_start),
        .ap_rst(ap_rst),
        .in_channels_ch1_address0(in_channels_ch1_address0),
        .in_channels_ch1_address1(in_channels_ch1_address1),
        .in_channels_ch1_ce0(in_channels_ch1_ce0),
        .in_channels_ch1_ce1(in_channels_ch1_ce1),
        .in_channels_ch1_d0(in_channels_ch1_d0),
        .in_channels_ch1_d1(in_channels_ch1_d1),
        .in_channels_ch1_q0(in_channels_ch1_q0),
        .in_channels_ch1_q1(in_channels_ch1_q1),
        .in_channels_ch1_we0(in_channels_ch1_we0),
        .in_channels_ch1_we1(in_channels_ch1_we1),
        .in_channels_ch2_address0(in_channels_ch2_address0),
        .in_channels_ch2_address1(in_channels_ch2_address1),
        .in_channels_ch2_ce0(in_channels_ch2_ce0),
        .in_channels_ch2_ce1(in_channels_ch2_ce1),
        .in_channels_ch2_d0(in_channels_ch2_d0),
        .in_channels_ch2_d1(in_channels_ch2_d1),
        .in_channels_ch2_q0(in_channels_ch2_q0),
        .in_channels_ch2_q1(in_channels_ch2_q1),
        .in_channels_ch2_we0(in_channels_ch2_we0),
        .in_channels_ch2_we1(in_channels_ch2_we1),
        .in_channels_ch3_address0(in_channels_ch3_address0),
        .in_channels_ch3_address1(in_channels_ch3_address1),
        .in_channels_ch3_ce0(in_channels_ch3_ce0),
        .in_channels_ch3_ce1(in_channels_ch3_ce1),
        .in_channels_ch3_d0(in_channels_ch3_d0),
        .in_channels_ch3_d1(in_channels_ch3_d1),
        .in_channels_ch3_q0(in_channels_ch3_q0),
        .in_channels_ch3_q1(in_channels_ch3_q1),
        .in_channels_ch3_we0(in_channels_ch3_we0),
        .in_channels_ch3_we1(in_channels_ch3_we1),
        .in_height(in_height),
        .in_width(in_width),
        .out_channels_ch1_address0(out_channels_ch1_address0),
        .out_channels_ch1_address1(out_channels_ch1_address1),
        .out_channels_ch1_ce0(out_channels_ch1_ce0),
        .out_channels_ch1_ce1(out_channels_ch1_ce1),
        .out_channels_ch1_d0(out_channels_ch1_d0),
        .out_channels_ch1_d1(out_channels_ch1_d1),
        .out_channels_ch1_q0(out_channels_ch1_q0),
        .out_channels_ch1_q1(out_channels_ch1_q1),
        .out_channels_ch1_we0(out_channels_ch1_we0),
        .out_channels_ch1_we1(out_channels_ch1_we1),
        .out_channels_ch2_address0(out_channels_ch2_address0),
        .out_channels_ch2_address1(out_channels_ch2_address1),
        .out_channels_ch2_ce0(out_channels_ch2_ce0),
        .out_channels_ch2_ce1(out_channels_ch2_ce1),
        .out_channels_ch2_d0(out_channels_ch2_d0),
        .out_channels_ch2_d1(out_channels_ch2_d1),
        .out_channels_ch2_q0(out_channels_ch2_q0),
        .out_channels_ch2_q1(out_channels_ch2_q1),
        .out_channels_ch2_we0(out_channels_ch2_we0),
        .out_channels_ch2_we1(out_channels_ch2_we1),
        .out_channels_ch3_address0(out_channels_ch3_address0),
        .out_channels_ch3_address1(out_channels_ch3_address1),
        .out_channels_ch3_ce0(out_channels_ch3_ce0),
        .out_channels_ch3_ce1(out_channels_ch3_ce1),
        .out_channels_ch3_d0(out_channels_ch3_d0),
        .out_channels_ch3_d1(out_channels_ch3_d1),
        .out_channels_ch3_q0(out_channels_ch3_q0),
        .out_channels_ch3_q1(out_channels_ch3_q1),
        .out_channels_ch3_we0(out_channels_ch3_we0),
        .out_channels_ch3_we1(out_channels_ch3_we1),
        .out_height(out_height),
        .out_height_ap_vld(out_height_ap_vld),
        .out_width(out_width),
        .out_width_ap_vld(out_width_ap_vld));
endmodule
