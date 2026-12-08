## =============================================================================
## Board 1 : Basys3 - MicroBlaze + axi_spi_fnd_ip (SPI Master)
##   SPI master output -> Pmod JA (top row)  ->  jumper wire  ->  Board 2
##
##   JA1 (J1) : SCLK   (out)
##   JA2 (L2) : MOSI   (out)
##   JA3 (J2) : MISO   (in)
##   JA4 (G2) : SS_n   (out)
##   JA5      : GND    <-- connect to GND of Board 2 (common ground!)
## =============================================================================

## Clock 100MHz
set_property -dict { PACKAGE_PIN W5   IOSTANDARD LVCMOS33 } [get_ports { sys_clock }]; #Sch=CLK100MHZ
create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports sys_clock]

## Reset : BTNC
set_property -dict { PACKAGE_PIN U18  IOSTANDARD LVCMOS33 } [get_ports { reset }]; #Sch=BTNC

## Buttons (AXI GPIO, input only)  [0]U [1]L [2]R [3]D
set_property -dict { PACKAGE_PIN T18  IOSTANDARD LVCMOS33 } [get_ports { btn_tri_i[0] }]; #Sch=BTNU
set_property -dict { PACKAGE_PIN W19  IOSTANDARD LVCMOS33 } [get_ports { btn_tri_i[1] }]; #Sch=BTNL
set_property -dict { PACKAGE_PIN T17  IOSTANDARD LVCMOS33 } [get_ports { btn_tri_i[2] }]; #Sch=BTNR
set_property -dict { PACKAGE_PIN U17  IOSTANDARD LVCMOS33 } [get_ports { btn_tri_i[3] }]; #Sch=BTND

## SPI Master -> Pmod JA
set_property -dict { PACKAGE_PIN J1   IOSTANDARD LVCMOS33 } [get_ports { spi_sclk }]; #Sch=JA1
set_property -dict { PACKAGE_PIN L2   IOSTANDARD LVCMOS33 } [get_ports { spi_mosi }]; #Sch=JA2
set_property -dict { PACKAGE_PIN J2   IOSTANDARD LVCMOS33 } [get_ports { spi_miso }]; #Sch=JA3
set_property -dict { PACKAGE_PIN G2   IOSTANDARD LVCMOS33 } [get_ports { spi_ss_n }]; #Sch=JA4
set_property PULLDOWN true [get_ports { spi_miso }]
## board-to-board jumper wire : slow slew to reduce ringing on SCLK
set_property SLEW SLOW [get_ports { spi_sclk spi_mosi spi_ss_n }]
## SPI pins are asynchronous to the other board
set_false_path -to   [get_ports { spi_sclk spi_mosi spi_ss_n }]
set_false_path -from [get_ports { spi_miso }]

## USB-UART (AXI UART Lite, xil_printf)
set_property -dict { PACKAGE_PIN B18  IOSTANDARD LVCMOS33 } [get_ports { usb_uart_rxd }]; #Sch=RsRx
set_property -dict { PACKAGE_PIN A18  IOSTANDARD LVCMOS33 } [get_ports { usb_uart_txd }]; #Sch=RsTx

set_property CONFIG_VOLTAGE 3.3 [current_design]
set_property CFGBVS VCCO [current_design]
