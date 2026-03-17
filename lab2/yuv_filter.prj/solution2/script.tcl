############################################################
## This file is generated automatically by Vitis HLS.
## Please DO NOT edit it.
## Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
## Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
############################################################
open_project yuv_filter.prj
set_top yuv_filter
add_files yuv_filter.c
add_files -tb test_data -cflags "-Wno-unknown-pragmas"
add_files -tb yuv_filter_test.c -cflags "-Wno-unknown-pragmas"
add_files -tb image_aux.c -cflags "-Wno-unknown-pragmas"
open_solution "solution2" -flow_target vivado
set_part {xc7z020-clg400-1}
create_clock -period 10 -name default
config_dataflow -default_channel fifo
config_export -flow syn -format ip_catalog -rtl verilog -vivado_clock 10
source "./yuv_filter.prj/solution2/directives.tcl"
csim_design
csynth_design
cosim_design
export_design -flow syn -rtl verilog -format ip_catalog
