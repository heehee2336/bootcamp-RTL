//Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
//Date        : Tue Nov 24 14:50:07 2026
//Host        : DESKTOP-7CFQ9ND running 64-bit major release  (build 9200)
//Command     : generate_target design_1_wrapper.bd
//Design      : design_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_1_wrapper
   (btn_tri_i,
    diff_clock_rtl_clk_n,
    diff_clock_rtl_clk_p,
    fnd_com_tri_i,
    fnd_font_tri_i,
    led_tri_i,
    reset,
    rx_0,
    sw_tri_i,
    uart_tx,
    usb_uart_rxd,
    usb_uart_txd);
  input [3:0]btn_tri_i;
  input diff_clock_rtl_clk_n;
  input diff_clock_rtl_clk_p;
  input [3:0]fnd_com_tri_i;
  input [7:0]fnd_font_tri_i;
  input [15:0]led_tri_i;
  input reset;
  input rx_0;
  input [15:0]sw_tri_i;
  output uart_tx;
  input usb_uart_rxd;
  output usb_uart_txd;

  wire [3:0]btn_tri_i;
  wire diff_clock_rtl_clk_n;
  wire diff_clock_rtl_clk_p;
  wire [3:0]fnd_com_tri_i;
  wire [7:0]fnd_font_tri_i;
  wire [15:0]led_tri_i;
  wire reset;
  wire rx_0;
  wire [15:0]sw_tri_i;
  wire uart_tx;
  wire usb_uart_rxd;
  wire usb_uart_txd;

  design_1 design_1_i
       (.btn_tri_i(btn_tri_i),
        .diff_clock_rtl_clk_n(diff_clock_rtl_clk_n),
        .diff_clock_rtl_clk_p(diff_clock_rtl_clk_p),
        .fnd_com_tri_i(fnd_com_tri_i),
        .fnd_font_tri_i(fnd_font_tri_i),
        .led_tri_i(led_tri_i),
        .reset(reset),
        .rx_0(rx_0),
        .sw_tri_i(sw_tri_i),
        .uart_tx(uart_tx),
        .usb_uart_rxd(usb_uart_rxd),
        .usb_uart_txd(usb_uart_txd));
endmodule
