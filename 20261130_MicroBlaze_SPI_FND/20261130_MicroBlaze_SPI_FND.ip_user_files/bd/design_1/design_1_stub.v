// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Mon Nov 30 16:59:20 2026
// Host        : DESKTOP-7CFQ9ND running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               d:/LeeSH/RTL/20261130_MicroBlaze_SPI_FND/20261130_MicroBlaze_SPI_FND.gen/sources_1/bd/design_1/design_1_stub.v
// Design      : design_1
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
module design_1(btn_tri_i, fnd_com, fnd_data, reset, sys_clock, 
  usb_uart_rxd, usb_uart_txd)
/* synthesis syn_black_box black_box_pad_pin="btn_tri_i[3:0],fnd_com[3:0],fnd_data[7:0],reset,sys_clock,usb_uart_rxd,usb_uart_txd" */;
  input [3:0]btn_tri_i;
  output [3:0]fnd_com;
  output [7:0]fnd_data;
  input reset;
  input sys_clock;
  input usb_uart_rxd;
  output usb_uart_txd;
endmodule
