## =============================================================================
## Board 2 : Basys3 - SPI Slave FND Controller (spi_fnd_slave_top)
##   SPI input from Board 1 (Pmod JA) -> Pmod JXADC (top row, left side)
##
##   JXADC1 (J3) : SCLK  (in)   <- Board1 JA1
##   JXADC2 (L3) : MOSI  (in)   <- Board1 JA2
##   JXADC3 (M2) : MISO  (out)  -> Board1 JA3
##   JXADC4 (N2) : SS_n  (in)   <- Board1 JA4
##   JXADC5      : GND          -- Board1 JA5 GND (common ground!)
##
##   * To use Pmod JA instead, comment the JXADC block and uncomment the JA block
## =============================================================================

## Clock 100MHz
set_property -dict { PACKAGE_PIN W5   IOSTANDARD LVCMOS33 } [get_ports { clk }]; #Sch=CLK100MHZ
create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports clk]

## Reset : BTNC
set_property -dict { PACKAGE_PIN U18  IOSTANDARD LVCMOS33 } [get_ports { reset }]; #Sch=BTNC

## SPI Slave <- Pmod JXADC (used as digital I/O)
set_property -dict { PACKAGE_PIN J3   IOSTANDARD LVCMOS33 } [get_ports { sclk }]; #Sch=XA1_P
set_property -dict { PACKAGE_PIN L3   IOSTANDARD LVCMOS33 } [get_ports { mosi }]; #Sch=XA2_P
set_property -dict { PACKAGE_PIN M2   IOSTANDARD LVCMOS33 } [get_ports { miso }]; #Sch=XA3_P
set_property -dict { PACKAGE_PIN N2   IOSTANDARD LVCMOS33 } [get_ports { ss_n }]; #Sch=XA4_P

## (alternative) SPI Slave <- Pmod JA
#set_property -dict { PACKAGE_PIN J1   IOSTANDARD LVCMOS33 } [get_ports { sclk }]; #Sch=JA1
#set_property -dict { PACKAGE_PIN L2   IOSTANDARD LVCMOS33 } [get_ports { mosi }]; #Sch=JA2
#set_property -dict { PACKAGE_PIN J2   IOSTANDARD LVCMOS33 } [get_ports { miso }]; #Sch=JA3
#set_property -dict { PACKAGE_PIN G2   IOSTANDARD LVCMOS33 } [get_ports { ss_n }]; #Sch=JA4

## idle level when Board 1 is not connected : SS_n=1 (inactive), SCLK=0
set_property PULLUP   true [get_ports { ss_n }]
set_property PULLDOWN true [get_ports { sclk mosi }]
## asynchronous inputs (2-FF synchronized inside spi_slave)
set_false_path -from [get_ports { sclk mosi ss_n }]
set_false_path -to   [get_ports { miso }]

## 7 Segment
set_property -dict { PACKAGE_PIN W7   IOSTANDARD LVCMOS33 } [get_ports { fnd_data[0] }]; #Sch=CA
set_property -dict { PACKAGE_PIN W6   IOSTANDARD LVCMOS33 } [get_ports { fnd_data[1] }]; #Sch=CB
set_property -dict { PACKAGE_PIN U8   IOSTANDARD LVCMOS33 } [get_ports { fnd_data[2] }]; #Sch=CC
set_property -dict { PACKAGE_PIN V8   IOSTANDARD LVCMOS33 } [get_ports { fnd_data[3] }]; #Sch=CD
set_property -dict { PACKAGE_PIN U5   IOSTANDARD LVCMOS33 } [get_ports { fnd_data[4] }]; #Sch=CE
set_property -dict { PACKAGE_PIN V5   IOSTANDARD LVCMOS33 } [get_ports { fnd_data[5] }]; #Sch=CF
set_property -dict { PACKAGE_PIN U7   IOSTANDARD LVCMOS33 } [get_ports { fnd_data[6] }]; #Sch=CG
set_property -dict { PACKAGE_PIN V7   IOSTANDARD LVCMOS33 } [get_ports { fnd_data[7] }]; #Sch=DP
set_property -dict { PACKAGE_PIN U2   IOSTANDARD LVCMOS33 } [get_ports { fnd_com[0] }]; #Sch=AN0
set_property -dict { PACKAGE_PIN U4   IOSTANDARD LVCMOS33 } [get_ports { fnd_com[1] }]; #Sch=AN1
set_property -dict { PACKAGE_PIN V4   IOSTANDARD LVCMOS33 } [get_ports { fnd_com[2] }]; #Sch=AN2
set_property -dict { PACKAGE_PIN W4   IOSTANDARD LVCMOS33 } [get_ports { fnd_com[3] }]; #Sch=AN3

set_property CONFIG_VOLTAGE 3.3 [current_design]
set_property CFGBVS VCCO [current_design]
