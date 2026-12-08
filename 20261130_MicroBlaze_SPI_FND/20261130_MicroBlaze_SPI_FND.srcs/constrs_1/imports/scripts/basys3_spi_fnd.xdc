## Basys3 - MicroBlaze + axi_spi_fnd_ip + spi_fnd_controller

## Clock 100MHz
set_property -dict { PACKAGE_PIN W5   IOSTANDARD LVCMOS33 } [get_ports { clk }]; #Sch=CLK100MHZ
create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports clk]

# ## SPI Slave <- Pmod JXADC (used as digital I/O)
# set_property -dict { PACKAGE_PIN J3   IOSTANDARD LVCMOS33 } [get_ports { sclk }]; #Sch=XA1_P
# set_property -dict { PACKAGE_PIN L3   IOSTANDARD LVCMOS33 } [get_ports { mosi }]; #Sch=XA2_P
# set_property -dict { PACKAGE_PIN M2   IOSTANDARD LVCMOS33 } [get_ports { miso }]; #Sch=XA3_P
# set_property -dict { PACKAGE_PIN N2   IOSTANDARD LVCMOS33 } [get_ports { ss_n }]; #Sch=XA4_P

## (alternative) SPI Slave <- Pmod JA
#set_property -dict { PACKAGE_PIN J1   IOSTANDARD LVCMOS33 } [get_ports { sclk }]; #Sch=JA1
#set_property -dict { PACKAGE_PIN L2   IOSTANDARD LVCMOS33 } [get_ports { mosi }]; #Sch=JA2
#set_property -dict { PACKAGE_PIN J2   IOSTANDARD LVCMOS33 } [get_ports { miso }]; #Sch=JA3
#set_property -dict { PACKAGE_PIN G2   IOSTANDARD LVCMOS33 } [get_ports { ss_n }]; #Sch=JA4

# ## idle level when Board 1 is not connected : SS_n=1 (inactive), SCLK=0
# set_property PULLUP   true [get_ports { ss_n }]
# set_property PULLDOWN true [get_ports { sclk mosi }]
# ## asynchronous inputs (2-FF synchronized inside spi_slave)
# set_false_path -from [get_ports { sclk mosi ss_n }]
# set_false_path -to   [get_ports { miso }]

## Reset : BTNC
set_property -dict { PACKAGE_PIN U18  IOSTANDARD LVCMOS33 } [get_ports { reset }]; #Sch=BTNC

## Buttons (AXI GPIO, input only)  [0]U [1]L [2]R [3]D
set_property -dict { PACKAGE_PIN T18  IOSTANDARD LVCMOS33 } [get_ports { btn_tri_i[0] }]; #Sch=BTNU
set_property -dict { PACKAGE_PIN W19  IOSTANDARD LVCMOS33 } [get_ports { btn_tri_i[1] }]; #Sch=BTNL
set_property -dict { PACKAGE_PIN T17  IOSTANDARD LVCMOS33 } [get_ports { btn_tri_i[2] }]; #Sch=BTNR
set_property -dict { PACKAGE_PIN U17  IOSTANDARD LVCMOS33 } [get_ports { btn_tri_i[3] }]; #Sch=BTND

## 7 Segment (spi_fnd_controller)
set_property -dict { PACKAGE_PIN W7   IOSTANDARD LVCMOS33 } [get_ports { fnd_data[0] }]; #Sch=seg[0] CA
set_property -dict { PACKAGE_PIN W6   IOSTANDARD LVCMOS33 } [get_ports { fnd_data[1] }]; #Sch=seg[1] CB
set_property -dict { PACKAGE_PIN U8   IOSTANDARD LVCMOS33 } [get_ports { fnd_data[2] }]; #Sch=seg[2] CC
set_property -dict { PACKAGE_PIN V8   IOSTANDARD LVCMOS33 } [get_ports { fnd_data[3] }]; #Sch=seg[3] CD
set_property -dict { PACKAGE_PIN U5   IOSTANDARD LVCMOS33 } [get_ports { fnd_data[4] }]; #Sch=seg[4] CE
set_property -dict { PACKAGE_PIN V5   IOSTANDARD LVCMOS33 } [get_ports { fnd_data[5] }]; #Sch=seg[5] CF
set_property -dict { PACKAGE_PIN U7   IOSTANDARD LVCMOS33 } [get_ports { fnd_data[6] }]; #Sch=seg[6] CG
set_property -dict { PACKAGE_PIN V7   IOSTANDARD LVCMOS33 } [get_ports { fnd_data[7] }]; #Sch=dp

set_property -dict { PACKAGE_PIN U2   IOSTANDARD LVCMOS33 } [get_ports { fnd_com[0] }]; #Sch=an[0]
set_property -dict { PACKAGE_PIN U4   IOSTANDARD LVCMOS33 } [get_ports { fnd_com[1] }]; #Sch=an[1]
set_property -dict { PACKAGE_PIN V4   IOSTANDARD LVCMOS33 } [get_ports { fnd_com[2] }]; #Sch=an[2]
set_property -dict { PACKAGE_PIN W4   IOSTANDARD LVCMOS33 } [get_ports { fnd_com[3] }]; #Sch=an[3]

## USB-UART (AXI UART Lite, xil_printf)
set_property -dict { PACKAGE_PIN B18  IOSTANDARD LVCMOS33 } [get_ports { usb_uart_rxd }]; #Sch=RsRx
set_property -dict { PACKAGE_PIN A18  IOSTANDARD LVCMOS33 } [get_ports { usb_uart_txd }]; #Sch=RsTx

set_property CONFIG_VOLTAGE 3.3 [current_design]
set_property CFGBVS VCCO [current_design]
