//Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
//Date        : Mon Nov 30 12:18:30 2026
//Host        : DESKTOP-7CFQ9ND running 64-bit major release  (build 9200)
//Command     : generate_target design_1_wrapper.bd
//Design      : design_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_1_wrapper
   (btn_tri_i,
    reset,
    spi_miso,
    spi_mosi,
    spi_sclk,
    spi_ss_n,
    sys_clock,
    usb_uart_rxd,
    usb_uart_txd);
  input [3:0]btn_tri_i;
  input reset;
  input spi_miso;
  output spi_mosi;
  output spi_sclk;
  output spi_ss_n;
  input sys_clock;
  input usb_uart_rxd;
  output usb_uart_txd;

  wire [3:0]btn_tri_i;
  wire reset;
  wire spi_miso;
  wire spi_mosi;
  wire spi_sclk;
  wire spi_ss_n;
  wire sys_clock;
  wire usb_uart_rxd;
  wire usb_uart_txd;

  design_1 design_1_i
       (.btn_tri_i(btn_tri_i),
        .reset(reset),
        .spi_miso(spi_miso),
        .spi_mosi(spi_mosi),
        .spi_sclk(spi_sclk),
        .spi_ss_n(spi_ss_n),
        .sys_clock(sys_clock),
        .usb_uart_rxd(usb_uart_rxd),
        .usb_uart_txd(usb_uart_txd));
endmodule
